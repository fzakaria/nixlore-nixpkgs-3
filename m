From: "Rok Garbas" <rok@garbas.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] lets skip darcs for now
Date: Sun, 24 Aug 2014 23:39:54 +0000
Message-ID: <3774.patch.b7034be06eab@nixpkgs.nixlore.dev>
In-Reply-To: <3774@nixpkgs.nixlore.dev>
References: <3774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3774/commits/b7034be06eabcf910a1abcc1335e00b87fc46ef0
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/redmine.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/redmine.nix b/nixos/modules/services/misc/redmine.nix
index 7d13245c673d..7c1b770e4914 100644
--- a/nixos/modules/services/misc/redmine.nix
+++ b/nixos/modules/services/misc/redmine.nix
@@ -166,11 +166,12 @@ in {
       path = with pkgs; [
         imagemagickBig
         subversion
-        darcs
         mercurial
         cvs
         bazaar
         gitAndTools.git
+        # once we build binaries for darc enable it
+        #darcs
       ];
       preStart = ''
         for i in db files log tmp public/plugin_assets; do
