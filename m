From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bai-jamuree-font: init at 0-unstable-2018-08-08
Date: Tue, 22 Dec 2026 12:59:53 +0000
Message-ID: <605978.patch.592163d79be9@nixpkgs.nixlore.dev>
In-Reply-To: <605978@nixpkgs.nixlore.dev>
References: <605978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605978/commits/592163d79be96ac63c85d2da639d776661c5647b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 61f82cf8eb742862578ae624daf29b0ea30cbb08)
---
 pkgs/by-name/ba/bai-jamjuree-font/package.nix | 57 +++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/ba/bai-jamjuree-font/package.nix

diff --git a/pkgs/by-name/ba/bai-jamjuree-font/package.nix b/pkgs/by-name/ba/bai-jamjuree-font/package.nix
new file mode 100644
index 000000000000..471723e75bf0
--- /dev/null
+++ b/pkgs/by-name/ba/bai-jamjuree-font/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  installFonts,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "bai-jamjuree";
+  version = "0-unstable-2018-08-08";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "cadsondemak";
+    repo = "Bai-Jamjuree";
+    rev = "7b83d33d948a2e51cd824f186fcd58b2a8207ba7";
+    sha256 = "sha256-nPvzHcUimpmi9wUbwlTOwSN+Jbm5XsVRANalBLxGHcQ=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [ installFonts ];
+
+  outputs = [
+    "out"
+    "doc"
+  ];
+
+  dontInstallWebfonts = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $doc/bai-jamjuree
+    cp -r $src/OFL.txt $src/docs/* $doc/bai-jamjuree
+
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://cadsondemak.github.io/Bai-Jamjuree";
+    description = "Looped Thai and Latin sans serif inspired by Eurostile";
+    longDescription = ''
+      The silhouette of round corner rectangle was used as the base of the
+      design. Along with the unusual unbalanced curves were applied through out
+      the set. Bai Jamjuree is walking in the same footstep as Manop
+      Srisomporn’s classic “Nopporn” which pretty much inline with Erostile. A
+      choice for a distinctive headline and sub headline. Also can be use as
+      body text if in need for a unorthodox detail. Rapee Suveeranont and Virot
+      Chiraphadhanakul
+    '';
+    license = lib.licenses.ofl;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ toastal ];
+  };
+}
