From: "ryneeverett" <ryneeverett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kloak: init at v0.2
Date: Mon, 04 May 2020 19:02:40 +0000
Message-ID: <86824.patch.8e8010100a90@nixpkgs.nixlore.dev>
In-Reply-To: <86824@nixpkgs.nixlore.dev>
References: <86824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86824/commits/8e8010100a907152d520e9cb487bfb43db14ad87
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kloak/default.nix | 27 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/os-specific/linux/kloak/default.nix

diff --git a/pkgs/os-specific/linux/kloak/default.nix b/pkgs/os-specific/linux/kloak/default.nix
new file mode 100644
index 000000000000..2196454d644b
--- /dev/null
+++ b/pkgs/os-specific/linux/kloak/default.nix
@@ -0,0 +1,27 @@
+{ stdenv, fetchFromGitHub }:
+
+stdenv.mkDerivation rec {
+  pname = "kloak";
+  version = "0.2";
+
+  src = fetchFromGitHub {
+    owner = "vmonaco";
+    repo = "kloak";
+    rev = "v${version}";
+    sha256 = "1jkds8i3x419fcrgdskzbwypgqbyqcypg6kris600l1y7z6hapj9";
+  };
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp ./kloak ./eventcap $out/bin/
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Keystroke-level online anonymization kernel: obfuscates typing behavior at the device level";
+    longDescription = "Note that this requires loading the 'uinput' kernel module.";
+    homepage = "https://github.com/vmonaco/kloak";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ ryneeverett ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3fa8a2b4b156..dc6afe8a4a59 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1946,6 +1946,8 @@ in
 
   klaus = with python3Packages; toPythonApplication klaus;
 
+  kloak = callPackage ../os-specific/linux/kloak { };
+
   kramdown-rfc2629 = callPackage ../tools/text/kramdown-rfc2629 { };
 
   lcdproc = callPackage ../servers/monitoring/lcdproc { };
