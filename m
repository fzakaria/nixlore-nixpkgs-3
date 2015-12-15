From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python ansible, ansible2, mygpoclient: fix platforms
Date: Tue, 15 Dec 2015 08:05:13 +0000
Message-ID: <11734.patch.7f0080ac3216@nixpkgs.nixlore.dev>
In-Reply-To: <11734@nixpkgs.nixlore.dev>
References: <11734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11734/commits/7f0080ac321672bc85084ccc2516e68a13f8fb8e
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cabd4e81e1fb..958cd90faab1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -607,7 +607,7 @@ in modules // {
       description = "A simple automation tool";
       license = with licenses; [ gpl3] ;
       maintainers = with maintainers; [ joamaki ];
-      platforms = with platforms; [ linux darwin ];
+      platforms = with platforms; linux ++ darwin;
     };
   };
 
@@ -639,7 +639,7 @@ in modules // {
       description = "A simple automation tool";
       license     = with licenses; [ gpl3 ];
       maintainers = with maintainers; [ copumpkin ];
-      platforms   = with platforms; [ linux darwin ];
+      platforms   = with platforms; linux ++ darwin;
     };
   };
 
@@ -10539,7 +10539,7 @@ in modules // {
       '';
       homepage = https://thp.io/2010/mygpoclient/;
       license = with licenses; [ gpl3 ];
-      platforms = with platforms; [ linux darwin ];
+      platforms = with platforms; linux ++ darwin;
       maintainers = with maintainers; [ skeidel ];
     };
   };
