From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-shell: init at 0.0.1
Date: Wed, 04 Apr 2018 14:15:18 +0000
Message-ID: <38433.patch.4a180aa251aa@nixpkgs.nixlore.dev>
In-Reply-To: <38433@nixpkgs.nixlore.dev>
References: <38433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38433/commits/4a180aa251aaf6417e0a80cd9d67ac22ba7983f4
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/nixos-shell/default.nix    | 33 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 ++-
 2 files changed, 36 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/tools/virtualization/nixos-shell/default.nix

diff --git a/pkgs/tools/virtualization/nixos-shell/default.nix b/pkgs/tools/virtualization/nixos-shell/default.nix
new file mode 100644
index 000000000000..0b840b2482e5
--- /dev/null
+++ b/pkgs/tools/virtualization/nixos-shell/default.nix
@@ -0,0 +1,33 @@
+{ stdenv, bash, nix, fetchFromGitHub, makeWrapper }:
+
+stdenv.mkDerivation rec {
+  name = "nixos-shell-${version}";
+  version = "0.0.1";
+
+  buildInputs = [ bash ];
+  nativeBuildInputs = [ makeWrapper ];
+
+  src = fetchFromGitHub {
+    owner = "Mic92";
+    repo = "nixos-shell";
+    sha256 = "1rdv55s3597xyxc2rxc96wswcydh62h9jlrcnwhzrpdinzikafny";
+    rev = version;
+  };
+
+  preConfigure = ''
+    export PREFIX=$out
+  '';
+
+  postFixup = ''
+    wrapProgram $out/bin/nixos-shell \
+      --prefix PATH : "${nix}/bin"
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Spawns lightweight nixos vms in a shell";
+    homepage = https://github.com/Mic92/nixos-shell;
+    license = licenses.mit;
+    maintainers = with maintainers; [ mic92 ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1895e826076f..26838d5bbda1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -612,7 +612,7 @@ with pkgs;
   container-linux-config-transpiler = callPackage ../development/tools/container-linux-config-transpiler { };
 
   cconv = callPackage ../tools/text/cconv { };
-  
+
   chkcrontab = callPackage ../tools/admin/chkcrontab { };
 
   djmount = callPackage ../tools/filesystems/djmount { };
@@ -20552,6 +20552,8 @@ with pkgs;
 
   nixos-container = callPackage ../tools/virtualization/nixos-container { };
 
+  nixos-shell = callPackage ../tools/virtualization/nixos-shell { };
+
   norwester-font = callPackage ../data/fonts/norwester  {};
 
   nut = callPackage ../applications/misc/nut { };
