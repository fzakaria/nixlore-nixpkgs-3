From: "Lonny Wong" <lonnywong@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tsshd: 0.1.11 -> 0.1.12
Date: Sat, 26 Dec 2026 09:40:12 +0000
Message-ID: <607571.patch.9b8640e8ef14@nixpkgs.nixlore.dev>
In-Reply-To: <607571@nixpkgs.nixlore.dev>
References: <607571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607571/commits/9b8640e8ef14464d138dcd5a577bed5133d43d09
X-GitHub-Login: lonnywong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ts/tsshd/package.nix | 14 +++-----------
 1 file changed, 3 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ts/tsshd/package.nix b/pkgs/by-name/ts/tsshd/package.nix
index c1b2c52fe16b..88eb471e1ca3 100644
--- a/pkgs/by-name/ts/tsshd/package.nix
+++ b/pkgs/by-name/ts/tsshd/package.nix
@@ -10,30 +10,22 @@
 
 buildGoModule (finalAttrs: {
   pname = "tsshd";
-  version = "0.1.11";
+  version = "0.1.12";
 
   src = fetchFromGitHub {
     owner = "trzsz";
     repo = finalAttrs.pname;
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WJ951pYymDkNDdEZiHM9XNG8+IJgeMVhZPlUwH2un2Q=";
+    hash = "sha256-xDtjxtwnDbeMOiNgbB93UfAdhRsf4GGMaIMOTdpbs0w=";
   };
 
-  vendorHash = "sha256-45UmfPskyoamoFV+gXnHvqakH0g3C5nRFS80HfXiR2Q=";
+  vendorHash = "sha256-SLc0tBo1OJ7NPbUO/8ZT07i+eEPg+yW8CjNidxGnOJs=";
 
   ldflags = [
     "-s"
     "-w"
   ];
 
-  patches = [
-    (fetchpatch {
-      name = "session-tests-0.1.11.patch";
-      url = "https://github.com/trzsz/tsshd/commit/f1c022780e481b809e46febf5249c9705133603b.patch";
-      hash = "sha256-xBFhaMt5bfyNBIzPAmORigvjuiiXylhkh3Fes1r06Z0=";
-    })
-  ];
-
   # Enable for upstream KCP and QUIC tests which require UDP binding on localhost
   __darwinAllowLocalNetworking = true;
 
