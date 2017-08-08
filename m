From: "Charles Strahan" <charles@cstrahan.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] hardening: use lib.toList
Date: Tue, 08 Aug 2017 03:45:51 +0000
Message-ID: <28029.patch.9783a677f36e@nixpkgs.nixlore.dev>
In-Reply-To: <28029@nixpkgs.nixlore.dev>
References: <28029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28029/commits/9783a677f36e9fda024073a3bfb2f09eeb1030d8
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/make-derivation.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 569777472460..be98dee01abc 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -119,13 +119,9 @@ rec {
         "fortify" "stackprotector" "pic" "strictoverflow" "format" "relro" "bindnow"
       ];
 
-      hardeningDisable =
-        let val  = attrs.hardeningDisable or [ ];
-        in if builtins.isList val then val else [ val ];
+      hardeningDisable = lib.toList (attrs.hardeningDisable or [ ]);
 
-      hardeningEnable =
-        let val = attrs.hardeningEnable or [ ];
-        in if builtins.isList val then val else [ val ];
+      hardeningEnable = lib.toList (attrs.hardeningEnable or [ ]);
 
       enabledHardeningOptions =
         if builtins.elem "all" hardeningDisable
