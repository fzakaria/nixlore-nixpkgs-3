From: "Jaka Hudoklin" <jakahudoklin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Add NetworkManager-firewalld
Date: Mon, 24 Jun 2013 16:40:07 +0000
Message-ID: <674.patch.437d02b2adf7@nixpkgs.nixlore.dev>
In-Reply-To: <674@nixpkgs.nixlore.dev>
References: <674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/674/commits/437d02b2adf735b09ad9dd1a18ca6fc5bbcd05b6
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/network-manager/firewalld.nix  | 66 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 ++
 pkgs/top-level/python-packages.nix            | 28 ++++++++
 3 files changed, 98 insertions(+)
 create mode 100644 pkgs/tools/networking/network-manager/firewalld.nix

diff --git a/pkgs/tools/networking/network-manager/firewalld.nix b/pkgs/tools/networking/network-manager/firewalld.nix
new file mode 100644
index 000000000000..7d2d2b791c62
--- /dev/null
+++ b/pkgs/tools/networking/network-manager/firewalld.nix
@@ -0,0 +1,66 @@
+{stdenv, buildPythonPackage, fetchurl, pkgconfig, intltool,
+ networkmanager, networkmanagerapplet, ebtables, iptables, gtk3,
+ pygobject3, pythonDBus, libnotify, slip}:
+
+buildPythonPackage (rec {
+  name = "NetworkManager-${pname}-${version}";
+  namePrefix = "";  # We don't want to prefix it with python
+  pname = "firewalld";
+  version = "0.3.3";
+
+  src = fetchurl {
+    url = "http://fedorahosted.org/released/${pname}/${pname}-${version}.tar.bz2";
+    sha256 = "3fc9aa4fe177f07167048e50308cfda3875df03a454bab2110f81219fe98362d";
+  };
+
+  buildInputs = [ pkgconfig intltool networkmanager networkmanagerapplet ebtables iptables gtk3 ];
+  propagatedBuildInputs = [ pygobject3 pythonDBus libnotify slip ];
+
+  preConfigure = ''
+    substituteInPlace "src/firewall-applet" \
+        --replace "/usr/bin/nm-connection-editor" "${networkmanagerapplet}/bin/nm-connection-editor"
+    substituteInPlace "src/firewall-config" \
+        --replace "/usr/bin/nm-connection-editor" "${networkmanagerapplet}/bin/nm-connection-editor"
+    substituteInPlace "src/firewall/config/__init__.py.in" \
+        --replace "/usr/share/" "$out/share/"
+    substituteInPlace "src/firewall/core/ebtables.py" \
+        --replace "/sbin/ebtables" "${ebtables}/sbin/ebtables"
+    substituteInPlace "src/firewall/core/ipXtables.py" \
+        --replace "/sbin/iptables" "${iptables}/sbin/iptables"
+    substituteInPlace "src/firewall/core/ipXtables.py" \
+        --replace "/sbin/ip6tables" "${iptables}/sbin/ip6tables"
+  '';
+
+  configureFlags = [
+    "--with-systemd-unitdir=$(out)/etc/systemd/system/"
+    "--sysconfdir=/etc" "--localstatedir=/var"
+  ];
+
+  buildPhase = '''';  # reset to default build phase
+  installCommand = ''make install prefix=$out sysconfdir=$out/etc localstatedir=$out/var'';
+
+  # Prefix it with library paths to gtk and libnotify and with gi_typelibs
+  postInstall = ''
+    for file in "$out"/bin/*; do
+      wrapProgram $file \
+        --prefix LD_LIBRARY_PATH : ${gtk3}/lib:${libnotify}/lib \
+        --suffix-each GI_TYPELIB_PATH ':' "$typelibs"
+    done
+
+    mv $out/share/firewalld/gtk3_chooserbutton.py $out/lib/python2.7/site-packages
+  '';
+
+  # include inherited and exported typelibs, and make gobject introspection work
+  typelibs = map (x: x + x.gi_typelib_path) ([gtk3 libnotify networkmanager] ++
+             gtk3.gi_typelib_exports ++ libnotify.gi_typelib_exports);
+
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    homepage = https://fedoraproject.org/wiki/FirewallD;
+    description = "A firewall daemon with D-BUS interface providing a dynamic firewall";
+    license = licenses.gpl2;
+    maintainers = with maintainers; [ offline];
+    platforms = platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c8acc2c39c79..7c888764b324 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1298,6 +1298,10 @@ let
 
   networkmanagerapplet = newScope gnome ../tools/networking/network-manager-applet { };
 
+  networkmanager_firewalld = callPackage ../tools/networking/network-manager/firewalld.nix {
+    slip = pythonPackages.slip;
+  };
+
   pa_applet = callPackage ../tools/audio/pa-applet { };
 
   nilfs_utils = callPackage ../tools/filesystems/nilfs-utils {};
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f0e74a0277f1..95b8fb70df4c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4612,6 +4612,34 @@ pythonPackages = python.modules // rec {
   };
 
 
+  slip = buildPythonPackage rec {
+    version = "0.4.0";
+    name = "python-slip-${version}";
+
+    src = fetchurl {
+      url = "https://fedorahosted.org/released/python-slip/python-slip-${version}.tar.bz2";
+      sha256 = "04lj0xg78qawvl8q21d31q93iqbs8hrcrqf5b6aza5qyd1czlnnv";
+    };
+
+    propagatedBuildInputs = [ decorator pygobject pygtk pkgs.polkit pkgs.pythonDBus ];
+
+    buildPhase = ''make'';
+
+    installPhase = ''
+      mkdir $out
+      make DESTDIR="$out" PREFIX="." install
+    '';
+
+    doCheck = false;
+
+    meta = {
+      description = "Simple Library for Python from fedora";
+      homepage = https://fedorahosted.org/python-slip/
+      license = pkgs.lib.licenses.gpl2;
+    };
+  };
+
+
   supervisor = buildPythonPackage rec {
     name = "supervisor-3.0b2";
 
