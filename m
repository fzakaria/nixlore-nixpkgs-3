From: "Changlin Li" <mail@changlinli.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] ls4: Add comments explaining manual step
Date: Wed, 31 Jul 2019 02:19:10 +0000
Message-ID: <65619.patch.4e30f0381a2e@nixpkgs.nixlore.dev>
In-Reply-To: <65619@nixpkgs.nixlore.dev>
References: <65619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65619/commits/4e30f0381a2e660366c1d6d8b39d80bcd3f80bf1
X-GitHub-Login: changlinli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/logic/ls4/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/science/logic/ls4/default.nix b/pkgs/applications/science/logic/ls4/default.nix
index dde98d77ec4a..685a7911eec3 100644
--- a/pkgs/applications/science/logic/ls4/default.nix
+++ b/pkgs/applications/science/logic/ls4/default.nix
@@ -10,6 +10,8 @@
   preBuild = ''
     cd core
     # These object files were committed into the git repo, perhaps accidentally
+    # They are also not built by the included Makefile, so we're manually 
+    # regenerating them here.
     rm -f aiger.o
     rm -f aiger.o_32
     gcc -g -O3 -c aiger.c
