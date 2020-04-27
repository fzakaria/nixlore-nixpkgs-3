From: "Cyril Cohen" <cohen@crans.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fixup
Date: Mon, 27 Apr 2020 00:52:15 +0000
Message-ID: <86088.patch.6a22f478dc3a@nixpkgs.nixlore.dev>
In-Reply-To: <86088@nixpkgs.nixlore.dev>
References: <86088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86088/commits/6a22f478dc3a51664b6df829e6b82beb3502846b
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/mathcomp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/coq-modules/mathcomp/default.nix b/pkgs/development/coq-modules/mathcomp/default.nix
index e143c723e131..140bf8ab5364 100644
--- a/pkgs/development/coq-modules/mathcomp/default.nix
+++ b/pkgs/development/coq-modules/mathcomp/default.nix
@@ -120,8 +120,8 @@ let
     in loop [] l;
 
   pkgUp = l: r: l // r // {
-    meta     = l.meta // r.meta;
-    passthru = l.passthru // r.passthru;
+    meta     = (l.meta or {}) // (r.meta or {});
+    passthru = (l.passthru or {}) // (r.passthru or {});
   };
 
   coq = coqPackages.coq;
