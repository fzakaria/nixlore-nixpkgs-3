From: "lispy-dobby" <yilkalargawworkneh@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] changed CHICKEN_REPOSITORY_PATH to $HOME/lib/chicken/11
Date: Sun, 25 Aug 2019 10:11:10 +0000
Message-ID: <67432.patch.81a539db69e0@nixpkgs.nixlore.dev>
In-Reply-To: <67432@nixpkgs.nixlore.dev>
References: <67432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67432/commits/81a539db69e0216c2e65414b8c58deb781d849c2
X-GitHub-Login: yilkalargaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so that the user won't have trouble installing packages with chicken-install ( the permission denied error)
---
 pkgs/development/compilers/chicken/5/setup-hook.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/chicken/5/setup-hook.sh b/pkgs/development/compilers/chicken/5/setup-hook.sh
index f5ebaaf638e3..776fb97a2ca2 100644
--- a/pkgs/development/compilers/chicken/5/setup-hook.sh
+++ b/pkgs/development/compilers/chicken/5/setup-hook.sh
@@ -1,5 +1,5 @@
 addChickenRepositoryPath() {
-    addToSearchPathWithCustomDelimiter : CHICKEN_REPOSITORY_PATH "$1/lib/chicken/11/"
+    addToSearchPathWithCustomDelimiter : CHICKEN_REPOSITORY_PATH "$HOME/lib/chicken/11/"
     addToSearchPathWithCustomDelimiter : CHICKEN_INCLUDE_PATH "$1/share/"
 }
 
