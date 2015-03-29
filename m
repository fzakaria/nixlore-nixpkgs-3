From: "Remy Goldschmidt" <taktoa@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Fix grsec-path.patch (2)
Date: Sun, 29 Mar 2015 18:33:39 +0000
Message-ID: <7069.patch.d567e12eb772@nixpkgs.nixlore.dev>
In-Reply-To: <7069@nixpkgs.nixlore.dev>
References: <7069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7069/commits/d567e12eb772e389d8a0f31b1b7b6e5bc93eb20d
X-GitHub-Login: taktoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/grsec-path.patch | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/grsec-path.patch b/pkgs/os-specific/linux/kernel/grsec-path.patch
index e409f4a1638d..aaf7d80dc919 100644
--- a/pkgs/os-specific/linux/kernel/grsec-path.patch
+++ b/pkgs/os-specific/linux/kernel/grsec-path.patch
@@ -1,7 +1,7 @@
-diff --git a/a/kernel/kmod.c b/b/kernel/kmod.c
+diff --git a/kernel/kmod.c b/kernel/kmod.c
 index a26e825..29baec1 100644
---- a/a/kernel/kmod.c
-+++ b/b/kernel/kmod.c
+--- a/kernel/kmod.c
++++ b/kernel/kmod.c
 @@ -294,10 +294,9 @@ static int ____call_usermodehelper(void *data)
  	   out the path to be used prior to this point and are now operating
  	   on that copy
