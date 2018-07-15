From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Deprecate packageOverrides
Date: Sun, 15 Jul 2018 08:35:32 +0000
Message-ID: <43560.patch.811bd8122253@nixpkgs.nixlore.dev>
In-Reply-To: <43560@nixpkgs.nixlore.dev>
References: <43560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43560/commits/811bd8122253712e9536621fa3d734d63e6ca0cc
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/stage.nix | 23 +++++++++++++++++++++--
 1 file changed, 21 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index cc70950c497c..1e17d086561f 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -114,8 +114,27 @@ let
   # attributes to refer to the original attributes (e.g. "foo =
   # ... pkgs.foo ...").
   configOverrides = self: super:
-    lib.optionalAttrs allowCustomOverrides
-      ((config.packageOverrides or (super: {})) super);
+      (if allowCustomOverrides && config ? packageOverrides
+      then lib.warn ''
+        packageOverrides is deprecated in favour of the overlay mechanism.
+
+        A packageOverrides function can be ported into an overlay
+        simply by adding the self parameter, and replacing the
+        packageOverrides self pattern with it as appropriate. Thus,
+        the packageOverrides function
+
+        super: let self = super.pkgs; in { hello = super.callPackage ~/hello {}; }
+
+        Becomes the overlay
+
+        self: super: { hello = super.callPackage ~/hello {}; }
+
+        Overlays may be activated in a number of places. See the
+        relevant nixpkgs manual chapter for details.
+        https://nixos.org/nixpkgs/manual/#chap-overlays
+      '' config.packageOverrides
+      else (super: {}))
+      super;
 
   # Convenience attributes for instantitating package sets. Each of
   # these will instantiate a new version of allPackages. Currently the
