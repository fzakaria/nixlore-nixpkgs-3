From: "Tobias Geerinckx-Rice" <tobias.geerinckx.rice@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Add remotebox: VirtualBox client with remote management
Date: Tue, 23 Dec 2014 15:27:03 +0000
Message-ID: <5446.patch.bc5938b07d74@nixpkgs.nixlore.dev>
In-Reply-To: <5446@nixpkgs.nixlore.dev>
References: <5446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5446/commits/bc5938b07d744af76b014fda359de0685b7e2115
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/remotebox/default.nix      | 40 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/applications/virtualization/remotebox/default.nix

diff --git a/pkgs/applications/virtualization/remotebox/default.nix b/pkgs/applications/virtualization/remotebox/default.nix
new file mode 100644
index 000000000000..a257ef27e9fd
--- /dev/null
+++ b/pkgs/applications/virtualization/remotebox/default.nix
@@ -0,0 +1,40 @@
+{ stdenv, fetchurl, perl, perlPackages }:
+
+stdenv.mkDerivation rec {
+  version = "1.9";
+  name = "remotebox-${version}";
+
+  src = fetchurl {
+    url = "${meta.homepage}/downloads/RemoteBox-${version}.tar.bz2";
+    sha256 = "0vsfz2qmha9nz60fyksgqqyrw4lz9z2d5isnwqc6afn8z3i1qmkp";
+  };
+
+  buildInputs = [ perl perlPackages.Gtk2 perlPackages.SOAPLite ];
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp -a docs/ share/ $out
+
+    substituteInPlace remotebox --replace "\$Bin/" "\$Bin/../"
+    install -t $out/bin remotebox
+
+    mkdir -p $out/share/applications
+    cp -p packagers-readme/*.desktop $out/share/applications
+  '';
+
+  meta = with stdenv.lib; {
+    description = "VirtualBox client with remote management";
+    homepage = http://remotebox.knobgoblin.org.uk/;
+    license = with licenses; gpl2Plus;
+    longDescription = ''
+      VirtualBox is traditionally considered to be a virtualization solution
+      aimed at the desktop.  While it is certainly possible to install
+      VirtualBox on a server, it offers few remote management features beyond
+      using the vboxmanage command line.
+      RemoteBox aims to fill this gap by providing a graphical VirtualBox
+      client which is able to manage a VirtualBox server installation.
+    '';
+    maintainers = with maintainers; [ nckx ];
+    platforms = with platforms; all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c287ca23986a..cf728b89c88a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2274,6 +2274,8 @@ let
 
   remmina = callPackage ../applications/networking/remote/remmina {};
 
+  remotebox = callPackage ../applications/virtualization/remotebox {};
+
   renameutils = callPackage ../tools/misc/renameutils { };
 
   replace = callPackage ../tools/text/replace { };
