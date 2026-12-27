From: "Lonny Wong" <lonnywong@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tsshd: 0.1.11 -> 0.1.12
Date: Sun, 27 Dec 2026 13:44:40 +0000
Message-ID: <608053.patch.3ae5b0668378@nixpkgs.nixlore.dev>
In-Reply-To: <608053@nixpkgs.nixlore.dev>
References: <608053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608053/commits/3ae5b0668378184144bf36d8c8cb3b9937c68d8a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a752d118f26746114108fd917d79f0ff5604c07e)
---
 pkgs/by-name/ts/tsshd/package.nix | 15 +++------------
 1 file changed, 3 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ts/tsshd/package.nix b/pkgs/by-name/ts/tsshd/package.nix
index 11324869fc8e..bf5702b0ab1f 100644
--- a/pkgs/by-name/ts/tsshd/package.nix
+++ b/pkgs/by-name/ts/tsshd/package.nix
@@ -2,7 +2,6 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
-  fetchpatch,
   python3,
   versionCheckHook,
   nix-update-script,
@@ -10,30 +9,22 @@
 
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
 
