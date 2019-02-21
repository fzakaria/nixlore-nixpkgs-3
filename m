From: "James Kay" <james@hadean.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tcptrace: init at 6.6.7-5
Date: Thu, 21 Feb 2019 19:14:45 +0000
Message-ID: <56160.patch.204377b03119@nixpkgs.nixlore.dev>
In-Reply-To: <56160@nixpkgs.nixlore.dev>
References: <56160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56160/commits/204377b031190f430848ae13e9a67f2e69466ab4
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/tcptrace/default.nix    | 49 +++++++++++++++++++
 .../networking/tcptrace/fix-owners.patch      | 16 ++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 67 insertions(+)
 create mode 100644 pkgs/tools/networking/tcptrace/default.nix
 create mode 100644 pkgs/tools/networking/tcptrace/fix-owners.patch

diff --git a/pkgs/tools/networking/tcptrace/default.nix b/pkgs/tools/networking/tcptrace/default.nix
new file mode 100644
index 000000000000..1f9ab2b17307
--- /dev/null
+++ b/pkgs/tools/networking/tcptrace/default.nix
@@ -0,0 +1,49 @@
+{ stdenv, fetchurl, libpcap }:
+let
+  name        = "tcptrace";
+  origVersion = "6.6.7";
+  patch       = "5";
+
+  version      = "${origVersion}-${patch}";
+  srcTarball   = "${name}-${origVersion}.tar.gz";
+  patchTarball = "${name}_${version}.debian.tar.xz";
+  patchPath    = "${builtins.substring 0 1 name}/${name}/${patchTarball}";
+
+  debianPatches = fetchurl {
+    name   = "tcptrace-debian-patches.tar.xz";
+    url    = "mirror://debian/pool/main/${patchPath}";
+    sha256 = "0cx20064rw9v9jsh0fc91xy4sq8nzdn0wpp7fmg5d73fp544diyz";
+  };
+
+  origSrc = fetchurl {
+    url    = "http://www.tcptrace.org/download/${srcTarball}";
+    sha256 = "1g8hd6sqwf1f41am5m30kyy0i4wmdzy9ssj7g64s0g4ka500lf33";
+  };
+in stdenv.mkDerivation {
+  inherit name version;
+
+  srcs       = [ origSrc debianPatches ];
+  sourceRoot = "${name}-${origVersion}";
+  outputs    = [ "out" "man" ];
+
+  setOutputFlags = false;
+
+  patches  = [ ./fix-owners.patch ];
+  prePatch = ''
+    patches_deb=(../debian/patches/bug*)
+    patches+=" ''${patches_deb[*]}"
+  '';
+
+  buildInputs = [ libpcap ];
+  makeFlags   = [
+    "BINDIR=${placeholder "out"}/bin"
+    "MANDIR=${placeholder "man"}/share/man"
+  ];
+
+  meta = with stdenv.lib; {
+    description = "a tool for analysis of TCP dump files";
+    license     = licenses.gpl2Plus;
+    maintainers = with maintainers; [ twey ];
+    platforms   = platforms.unix;
+  };
+}
diff --git a/pkgs/tools/networking/tcptrace/fix-owners.patch b/pkgs/tools/networking/tcptrace/fix-owners.patch
new file mode 100644
index 000000000000..1b725f05087a
--- /dev/null
+++ b/pkgs/tools/networking/tcptrace/fix-owners.patch
@@ -0,0 +1,16 @@
+Index: tcptrace-6.6.1/Makefile.in
+===================================================================
+--- tcptrace-6.6.1.orig/Makefile.in
+--- tcptrace-6.6.1/Makefile.in
+@@ -286,9 +286,9 @@
+ # just a quick installation rule
+ INSTALL = ./install-sh -c
+ install: tcptrace install-man
+-	$(INSTALL) -m 755 -o bin -g bin tcptrace ${BINDIR}/tcptrace
++	$(INSTALL) -m 755 tcptrace ${BINDIR}/tcptrace
+ install-man: 
+-	$(INSTALL) -m 444 -o bin -g bin tcptrace.man $(MANDIR)/man1/tcptrace.1
++	$(INSTALL) -m 444 tcptrace.man $(MANDIR)/man1/tcptrace.1
+ 
+ 
+ 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 514bf8a170e6..de3cf04ac7b9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5704,6 +5704,8 @@ in
 
   tcpreplay = callPackage ../tools/networking/tcpreplay { };
 
+  tcptrace = callPackage ../tools/networking/tcptrace { };
+
   ted = callPackage ../tools/typesetting/ted { };
 
   teamviewer = libsForQt56.callPackage ../applications/networking/remote/teamviewer { };
