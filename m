From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] c-blosc2: 3.7.0 -> 3.9.2
Date: Sun, 22 Nov 2026 13:13:24 +0000
Message-ID: <591727.patch.b3ccb1f1520f@nixpkgs.nixlore.dev>
In-Reply-To: <591727@nixpkgs.nixlore.dev>
References: <591727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591727/commits/b3ccb1f1520fc30a0db64eed49181b998ac5602d
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261122131324.2s8rquIfQgjyUfw66okrZJeamQalL-WfPfAP5ldt7V4@z>

Diff: https://github.com/Blosc/c-blosc2/compare/v3.7.0...v3.9.2

Changelog: https://github.com/Blosc/c-blosc2/releases/tag/v3.9.2
---
 pkgs/by-name/c-/c-blosc2/package.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/c-/c-blosc2/package.nix b/pkgs/by-name/c-/c-blosc2/package.nix
index f304141b319d..f4157e2a4390 100644
--- a/pkgs/by-name/c-/c-blosc2/package.nix
+++ b/pkgs/by-name/c-/c-blosc2/package.nix
@@ -16,21 +16,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "c-blosc2";
-  version = "3.7.0";
+  version = "3.9.2";
 
   src = fetchFromGitHub {
     owner = "Blosc";
     repo = "c-blosc2";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-nNwCWOgE+W/RQ+ms/Ov6EQp7DnZXlnYOHJZZWizzWew=";
+    sha256 = "sha256-39lq88DZ7cv8LN4h+VrcUf1+by5kjnVC427ey8M+5+Y=";
   };
 
-  patches = [
-    # Fix heap buffer overflow in the ZFP compressors when the compressed
-    # stream is smaller than the input but larger than the output buffer
-    ./zfp-check-output-size.patch
-  ];
-
   # https://github.com/NixOS/nixpkgs/issues/144170
   postPatch = ''
     sed -i -E \
