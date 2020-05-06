From: "Florian Jacob" <projects+git@florianjacob.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitea: build package with go 1.13 as gitea 1.11 does not support go 1.14 This repairs the gitea wiki on NixOS 20.03. See https://github.com/go-gitea/gitea/issues/10552 for upstream issue.
Date: Wed, 06 May 2020 16:27:55 +0000
Message-ID: <87115.patch.893111de32dd@nixpkgs.nixlore.dev>
In-Reply-To: <87115@nixpkgs.nixlore.dev>
References: <87115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87115/commits/893111de32ddbeae347c4952168322bed0774133
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a0c885e705a9..d660fada503a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3701,7 +3701,12 @@ in
 
   git-latexdiff = callPackage ../tools/typesetting/git-latexdiff { };
 
-  gitea = callPackage ../applications/version-management/gitea { };
+  gitea = callPackage ../applications/version-management/gitea {
+    # gitea 1.11 does not support go 1.14, which results in the wiki being broken:
+    # See https://github.com/go-gitea/gitea/issues/10552
+    # TODO: gitea 1.12 will probably work with go 1.14, by which this statement can be removed
+    buildGoPackage = buildGo113Package;
+  };
 
   gl2ps = callPackage ../development/libraries/gl2ps { };
 
