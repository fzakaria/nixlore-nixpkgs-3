From: "CJ Toolseram" <chumphon.toolseram@ipscape.com.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] added pssh to darwin
Date: Wed, 29 Nov 2017 22:23:27 +0000
Message-ID: <32182.patch.bd79f231a6bd@nixpkgs.nixlore.dev>
In-Reply-To: <32182@nixpkgs.nixlore.dev>
References: <32182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32182/commits/bd79f231a6bd33d306b381264ececbfea47e4cb5
X-GitHub-Login: cjtoolseram
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/pssh/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/pssh/default.nix b/pkgs/tools/networking/pssh/default.nix
index 7ae41a3e1766..ddaf419e5658 100644
--- a/pkgs/tools/networking/pssh/default.nix
+++ b/pkgs/tools/networking/pssh/default.nix
@@ -19,7 +19,7 @@ pythonPackages.buildPythonApplication rec {
     '';
     inherit (src.meta) homepage;
     license = licenses.bsd3;
-    platforms = platforms.linux;
+    platforms = platforms.linux ++ platforms.darwin;
     maintainers = with maintainers; [ chris-martin ];
   };
 }
