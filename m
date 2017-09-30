From: "xd1le" <elisp.vim@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] luaPackages.luacheck: skip buildPhase
Date: Sat, 30 Sep 2017 14:19:15 +0000
Message-ID: <29954.patch.b584c46623eb@nixpkgs.nixlore.dev>
In-Reply-To: <29954@nixpkgs.nixlore.dev>
References: <29954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29954/commits/b584c46623eba3985686ae41b9318694a6cb59ac
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/lua-packages.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
index 164b8258162d..9bbb5a7c0c0c 100644
--- a/pkgs/top-level/lua-packages.nix
+++ b/pkgs/top-level/lua-packages.nix
@@ -86,6 +86,9 @@ let
 
     propagatedBuildInputs = [ lua ];
 
+    # No Makefile.
+    dontBuild = true;
+
     installPhase = ''
       ${lua}/bin/lua install.lua $out
       '';
