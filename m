From: =?utf-8?q?Bastian_K=C3=B6cher?= <git@kchr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetch-kde-qt: Store downloaded files directly in nix/store
Date: Wed, 23 May 2018 13:10:52 +0000
Message-ID: <40987.patch.ed3e78102c95@nixpkgs.nixlore.dev>
In-Reply-To: <40987@nixpkgs.nixlore.dev>
References: <40987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40987/commits/ed3e78102c952e595b0e91c7049805ec6e909978
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/fetch-kde-qt.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/maintainers/scripts/fetch-kde-qt.sh b/maintainers/scripts/fetch-kde-qt.sh
index 1357f87aaa5d..931a03339062 100755
--- a/maintainers/scripts/fetch-kde-qt.sh
+++ b/maintainers/scripts/fetch-kde-qt.sh
@@ -40,6 +40,7 @@ gawk -F , "{ print \$1 }" $csv | sort | uniq | while read name; do
     filename=$(gawk -F , "/^$name,$latestVersion,/ { print \$4 }" $csv)
     url="${src:2}"
     sha256=$(nix-hash --type sha256 --base32 --flat "$src")
+    nix-store --add "$src" > /dev/null
     cat >>"$SRCS" <<EOF
   $name = {
     version = "$latestVersion";
