From: "E26D48B308C7C1C39CD3C3E686B35D9789EBE4A5" <thetoddluci0@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencryptoki: 3.26.0-unstable-2026-04-09 -> 3.28.0
Date: Wed, 30 Dec 2026 04:33:36 +0000
Message-ID: <609275.patch.780e41bde072@nixpkgs.nixlore.dev>
In-Reply-To: <609275@nixpkgs.nixlore.dev>
References: <609275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609275/commits/780e41bde072f7529c05fb889da2822ff9092d76
X-GitHub-Login: TheToddLuci0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes:
- CVE-2026-40253
- CVE-2026-23893
- CVE-2026-22791
- GHSA-9f33-5pv5-wfcf
- GHSA-fqmw-982p-9mcf
- GHSA-qwh5-2x7g-8cpr
- GHSA-2jpf-963x-hrx6
- GHSA-fq9w-q64j-7fvp
---
 pkgs/by-name/op/opencryptoki/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/opencryptoki/package.nix b/pkgs/by-name/op/opencryptoki/package.nix
index f320c3df7791..fdf374dadbe1 100644
--- a/pkgs/by-name/op/opencryptoki/package.nix
+++ b/pkgs/by-name/op/opencryptoki/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "opencryptoki";
-  version = "3.26.0-unstable-2026-04-09";
+  version = "3.28.0";
 
   src = fetchFromGitHub {
     owner = "opencryptoki";
     repo = "opencryptoki";
-    rev = "ed378f463ef73364c89feb0fc923f4dc867332a3";
-    hash = "sha256-1DxlsjPoK3kIQkfguhOlzP2d7dneYRz/Qwp4cH30AhU=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-3gOdeIgfFUp64dHg16fyV3c7B+QsCu14C3GkiH9DUjM=";
   };
 
   nativeBuildInputs = [
