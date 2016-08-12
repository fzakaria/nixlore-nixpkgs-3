From: "Fernando J Pando" <fernando.pando@stelligent.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] txgithub fix
Date: Fri, 12 Aug 2016 16:33:42 +0000
Message-ID: <17699.patch.aeecf5f0d742@nixpkgs.nixlore.dev>
In-Reply-To: <17699@nixpkgs.nixlore.dev>
References: <17699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17699/commits/aeecf5f0d7427449745694c8d85c10f81fe13dc6
X-GitHub-Login: nand0p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e20059736b8b..69f82f2603ce 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -26599,8 +26599,14 @@ in modules // {
       sha256 = "16gbizy8vkxasxylwzj4p66yw8979nvzxdj6csidgmng7gi2k8nx";
     };
     propagatedBuildInputs = with self; [ pyopenssl twisted service-identity ];
-    doCheck = !isPy3k;
-    # ERROR: scripts/create_token.py, line 37 except usage.UsageError, errortext:except
+    # fix python3 issues
+    patchPhase = ''
+      sed -i 's/except usage.UsageError, errortext/except usage.UsageError as errortext/' txgithub/scripts/create_token.py
+      sed -i 's/except usage.UsageError, errortext/except usage.UsageError as errortext/' txgithub/scripts/gist.py
+      sed -i 's/print response\[\x27html_url\x27\]/print(response\[\x27html_url\x27\])/' txgithub/scripts/gist.py
+      sed -i '41d' txgithub/scripts/gist.py
+      sed -i '41d' txgithub/scripts/gist.py
+    '';
     meta = {
       description = "GitHub API client implemented using Twisted.";
       homepage    = "https://github.com/tomprince/txgithub";
