From: "Nicolas B. Pierron" <nicolas.b.pierron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] Add pkgsWithPackages function, and split pkgs expression.
Date: Fri, 06 Nov 2015 22:10:46 +0000
Message-ID: <10851.patch.c2134e1cf448@nixpkgs.nixlore.dev>
In-Reply-To: <10851@nixpkgs.nixlore.dev>
References: <10851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10851/commits/c2134e1cf448acb71d99cbef5de0772502dd0350
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/default.nix b/pkgs/top-level/default.nix
index 7df3282ce07b..46075fbda42a 100644
--- a/pkgs/top-level/default.nix
+++ b/pkgs/top-level/default.nix
@@ -105,7 +105,10 @@ let
   # (un-overridden) set of packages, allowing packageOverrides
   # attributes to refer to the original attributes (e.g. "foo =
   # ... pkgs.foo ...").
-  pkgs = pkgsWithOverridesWithPackages (self: config.packageOverrides or (super: {})) defaultPackages;
+  pkgs = pkgsWithPackages defaultPackages;
+
+  pkgsWithPackages =
+    pkgsWithOverridesWithPackages (self: config.packageOverrides or (super: {}));
 
   # Return the complete set of packages, after applying the overrides
   # returned by the `overrider' function (see above).  Warning: this
