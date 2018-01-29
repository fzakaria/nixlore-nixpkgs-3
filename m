From: =?utf-8?q?Ertugrul_S=C3=B6ylemez?= <esz@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] acc: init at 1.56
Date: Mon, 29 Jan 2018 04:30:33 +0000
Message-ID: <34372.patch.2fcc62ed9fd1@nixpkgs.nixlore.dev>
In-Reply-To: <34372@nixpkgs.nixlore.dev>
References: <34372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34372/commits/2fcc62ed9fd1ccfec0d4d589737764d11e610420
X-GitHub-Login: esoeylemez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/zdoom/acc.nix        | 28 ++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/games/zdoom/acc.nix

diff --git a/pkgs/games/zdoom/acc.nix b/pkgs/games/zdoom/acc.nix
new file mode 100644
index 000000000000..e40f0e176291
--- /dev/null
+++ b/pkgs/games/zdoom/acc.nix
@@ -0,0 +1,28 @@
+{ stdenv, fetchFromGitHub }:
+
+stdenv.mkDerivation rec {
+  name = "acc-${version}";
+  version = "1.56";
+
+  src = fetchFromGitHub {
+    owner = "rheit";
+    repo = "acc";
+    rev = version;
+    sha256 = "1vkb7cdj5pl0hr0jhl9laiyrfwng63ifaapqaxg4l0py06sd67p1";
+  };
+
+  enableParallelBuilding = true;
+
+  installPhase = ''
+    mkdir -p $out/bin $out/share/acc/scripts
+    install -m755 acc $out/bin/acc
+    install -m644 *.acs $out/share/acc/scripts
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Compiler for Action Code Script (ACS) for ZDoom/Hexen/Heretic-based games";
+    homepage = https://zdoom.org/wiki/ACC;
+    license = licenses.unfree;
+    maintainers = with maintainers; [ertes];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b2790304c0f3..baec8ec7b372 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -386,6 +386,8 @@ with pkgs;
 
   acbuild = callPackage ../applications/misc/acbuild { };
 
+  acc = callPackage ../games/zdoom/acc.nix { };
+
   acct = callPackage ../tools/system/acct { };
 
   acoustidFingerprinter = callPackage ../tools/audio/acoustid-fingerprinter {
