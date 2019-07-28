From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fusiondirectory: Init at 1.3
Date: Sun, 28 Jul 2019 16:52:13 +0000
Message-ID: <65511.patch.251ef7939665@nixpkgs.nixlore.dev>
In-Reply-To: <65511@nixpkgs.nixlore.dev>
References: <65511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65511/commits/251ef7939665c68b54b8ef3aae7f77f5ed561d48
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../web-apps/fusiondirectory/default.nix      | 130 ++++++++++++++++++
 .../fusiondirectory/setup-plugins.patch       |  38 +++++
 pkgs/top-level/all-packages.nix               |   2 +
 3 files changed, 170 insertions(+)
 create mode 100644 pkgs/servers/web-apps/fusiondirectory/default.nix
 create mode 100644 pkgs/servers/web-apps/fusiondirectory/setup-plugins.patch

diff --git a/pkgs/servers/web-apps/fusiondirectory/default.nix b/pkgs/servers/web-apps/fusiondirectory/default.nix
new file mode 100644
index 000000000000..f888ef4162bd
--- /dev/null
+++ b/pkgs/servers/web-apps/fusiondirectory/default.nix
@@ -0,0 +1,130 @@
+{ lib, stdenv, fetchurl, lndir, schema2ldif, scriptaculous
+, prototypejs, smarty3, smarty3-i18n, gettext, makeWrapper
+, perl, perlPackages, openldap, plugins ? [] }:
+stdenv.mkDerivation rec {
+  pname = "fusiondirectory";
+  version = "1.3";
+
+  srcs = [
+    (fetchurl {
+      url = "https://repos.fusiondirectory.org/sources/fusiondirectory/fusiondirectory-${version}.tar.gz";
+      sha256 = "1fs4w4bza882fvs4n3gdlbaxdi805h931lia9w1d2773bfq7k6xf";
+    })
+    (fetchurl {
+      url = "https://repos.fusiondirectory.org/sources/fusiondirectory/fusiondirectory-plugins-${version}.tar.gz";
+      sha256 = "0xnd4lcm7mh9dv2mvr7p51bwpz9g3s5672waqwqv0wb65wl7yvag";
+    })
+  ];
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  unpackPhase = ''
+    mkdir plugins fusiondirectory
+    for src in $srcs; do
+      case "$src" in
+        *fusiondirectory-plugins*)
+          tar xf "$src" -C plugins --strip-components=1
+          ;;
+        *)
+          tar xf "$src" -C fusiondirectory --strip-components=1
+          ;;
+      esac
+    done
+  '';
+
+  patches = [ ./setup-plugins.patch ];
+
+  postPatch = ''
+    # fusiondirectory-setup
+    sed -i \
+      -e 's:/usr/bin/perl:${perl}/bin/perl:g' \
+      -e "s:/var/www/fusiondirectory:$out:g" \
+      -e "s:/usr/share/php/smarty3:$out/share/smarty/Smarty.class.php:g" \
+      -e "s:/var/cache/fusiondirectory:$out/share/cache:g" \
+      -e 's:"msgcat:"${gettext}/bin/msgcat:g' \
+      -e 's:"msgfmt:"${gettext}/bin/msgfmt:g' \
+      -e '/use Term::ReadKey;/d' \
+      -e '/as root/d' \
+      fusiondirectory/contrib/bin/fusiondirectory-setup
+
+    # fusiondirectory-insert-schema
+    sed -i \
+      -e 's:/usr/bin/perl:${perl}/bin/perl:g' \
+      -e 's:ldap-schema-manager:${schema2ldif}/bin/ldap-schema-manager:g' \
+      -e "s:/etc/ldap/schema/fusiondirectory:$out/etc/schema:g" \
+      fusiondirectory/contrib/bin/fusiondirectory-insert-schema
+
+    # Path to ldapsearch
+    sed -i \
+      -e 's: = "ldapsearch: = "${openldap}/bin/ldapsearch:g' \
+      fusiondirectory/include/class_ldap.inc
+
+    # Path to fusiondirectory.auth
+    sed -i "s:CACHE_DIR:'/var/spool/fusiondirectory/':g" fusiondirectory/setup/class_setupStepWelcome.inc
+
+    # Plugin installation
+    sed -i 's/@@plugins@@/"${lib.concatStringsSep "\", \"" plugins}"/g' fusiondirectory/contrib/bin/fusiondirectory-setup
+  '';
+
+  installPhase = ''
+    # Core
+    mkdir -p $out
+    cp -r fusiondirectory/{html,ihtml,include,locale,plugins,setup} $out
+
+    # Binaries
+    install -Dm755 -t $out/bin fusiondirectory/contrib/bin/fusiondirectory-setup
+    install -Dm755 -t $out/bin fusiondirectory/contrib/bin/fusiondirectory-insert-schema
+    wrapProgram $out/bin/fusiondirectory-setup \
+      --set PERL5LIB "${perlPackages.makePerlPath (with perlPackages; [ PathClass NetLDAP
+      MIMEBase64 CryptPasswdMD5 CryptCBC FileCopyRecursive ArchiveExtract XMLTwig DigestSHA1
+      DataDumper ConvertASN1 XMLParser ])}"
+
+    # man pages
+    mkdir -p $out/share/man/man{1,5}
+    gzip -c fusiondirectory/contrib/man/fusiondirectory.conf.5 > $out/share/man/man5/fusiondirectory.conf.5.gz
+    gzip -c fusiondirectory/contrib/man/fusiondirectory-setup.1 > $out/share/man/man1/fusiondirectory-setup.1.gz
+    gzip -c fusiondirectory/contrib/man/fusiondirectory-insert-schema.1 > $out/share/man/man1/fusiondirectory-insert-schema.1.gz
+
+    # Schemas
+    install -Dm644 -t $out/etc/schema fusiondirectory/contrib/openldap/* plugins/*/contrib/openldap/*
+
+    # smarty
+    # Cannot symlinks because plugin resolving would use the wrong directory
+    cp -ra ${smarty3}/ $out/share/smarty/
+    chmod 755 $out/share/smarty/plugins
+
+    # smarty plugins
+    install -m644 -t $out/share/smarty/plugins fusiondirectory/contrib/smarty/plugins/*
+    ln -s ${smarty3-i18n}/block.t.php $out/share/smarty/plugins/
+
+    # JavaScript libraries
+    ln -s -t $out/html/include ${scriptaculous}/*
+    ln -s ${prototypejs} $out/html/include/prototype.js
+
+    # Cache
+    mkdir -p $out/share/cache $out/share/cache/template $out/share/cache/locale
+    ln -s /var/cache/fusiondirectory/tmp $out/share/cache/tmp
+    ln -s /var/cache/fusiondirectory/fai $out/share/cache/fai
+    ln -s /var/cache/fusiondirectory/supann $out/share/cache/supann
+    install -Dm644 -t $out/share/cache/template fusiondirectory/contrib/fusiondirectory.conf
+
+    # Plugins and caches
+    $out/bin/fusiondirectory-setup --write-vars --install-plugins
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Provides a solution to daily management of data stored in an LDAP directory";
+    longDescription = ''
+      FusionDirectory provides a solution to daily management of data stored in an LDAP directory.
+      Becoming the cornerstone of the information system, the corporate directory becomes more
+      complex offering more data and managing more infrastructure services.
+
+      This interface is simple and can be used to delegate fully or partly the data management
+      to non-specialists.
+    '';
+    license = licenses.gpl2;
+    homepage = "https://www.fusiondirectory.org/";
+    maintainers = with maintainers; [ das_j ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/servers/web-apps/fusiondirectory/setup-plugins.patch b/pkgs/servers/web-apps/fusiondirectory/setup-plugins.patch
new file mode 100644
index 000000000000..6095d6099867
--- /dev/null
+++ b/pkgs/servers/web-apps/fusiondirectory/setup-plugins.patch
@@ -0,0 +1,38 @@
+--- a/fusiondirectory/contrib/bin/fusiondirectory-setup	1070-01-01 00:00:00.000000000 +0000
++++ b/fusiondirectory/contrib/bin/fusiondirectory-setup	1070-01-01 00:00:00.000000000 +0000
+@@ -1110,32 +1110,13 @@
+ 
+ # function that install all the FD's plugins from a directory
+ sub install_plugins {
+-  # ask for the plugins archive
+-  my $plugins_archive = ask_user_input ("Where is your plugins archive ?");
+-  die ("! ".$plugins_archive." doesn't exists") if (!-e $plugins_archive);
+-
+-  # check the archive format
+-  $plugins_archive =~ /^.*\/(.*).tar.gz$/;
+-  my $name = $1 or die ("! Unkwnow archive $plugins_archive");
+-
+-  # where the extract files will go
+-  my $tmp_plugins_dir = "/tmp";
+-
+-  print ("Installing plugins into $vars{fd_home}, please wait...\n");
+-
+-  my $dir = dir ($tmp_plugins_dir."/".$name);
+-
+-  # extract the plugins archive
+-  my $archive = Archive::Extract->new (archive => $plugins_archive);
+-  my $extract = $archive->extract( to => "$tmp_plugins_dir" ) or die ("! Unable to extract $plugins_archive\n");
+-
+-  my @plugins = $dir->children;
++  my $dir = "/build/plugins";
++  my @plugins = (@@plugins@@);
+
+   chdir ($dir) or die ("! Unable to move to $dir\n");
+
+-  foreach my $plugin_path (@plugins) {
+-    $plugin_path =~ /^$tmp_plugins_dir\/$name\/(.*)$/;
+-    my $plugin = $1;
++  foreach my $plugin (@plugins) {
++    my $plugin_path = $dir."/".$plugin;
+
+     # copy addons into plugins
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b6e7251c7cbe..c84d9db67c90 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14383,6 +14383,8 @@ in
     inherit (darwin.apple_sdk.frameworks) SystemConfiguration;
   };
 
+  fusiondirectory = callPackage ../servers/web-apps/fusiondirectory { };
+
   fusionInventory = callPackage ../servers/monitoring/fusion-inventory { };
 
   gatling = callPackage ../servers/http/gatling { };
