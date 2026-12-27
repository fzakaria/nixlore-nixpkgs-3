From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] applyPatches: enable strictDeps, structuredAttrs
Date: Sun, 27 Dec 2026 02:11:07 +0000
Message-ID: <607859.patch.bcfb702625ba@nixpkgs.nixlore.dev>
In-Reply-To: <607859@nixpkgs.nixlore.dev>
References: <607859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607859/commits/bcfb702625bacd1557d77110a155df2ca2a61649
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/trivial-builders/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
index dcd69ab5f1dc..679ec7cb758c 100644
--- a/pkgs/build-support/trivial-builders/default.nix
+++ b/pkgs/build-support/trivial-builders/default.nix
@@ -1091,6 +1091,9 @@ rec {
               throw "applyPatches: please supply a `name` argument because a default name can only be computed when the `src` is a path or is an attribute set with a `name` attribute."
           );
 
+        __structuredAttrs = true;
+        strictDeps = true;
+
         # Manually setting `name` can mess up positioning.
         # This should fix it.
         pos = builtins.unsafeGetAttrPos "src" args;
