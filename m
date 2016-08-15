From: "Yegor Timoshenko" <yegortimoshenko@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Readd --retry 3
Date: Mon, 15 Aug 2016 14:30:01 +0000
Message-ID: <17757.patch.a26d9e3ba868@nixpkgs.nixlore.dev>
In-Reply-To: <17757@nixpkgs.nixlore.dev>
References: <17757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17757/commits/a26d9e3ba8680865fea4b2cb906e7de954f3aa27
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchurl/builder.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/fetchurl/builder.sh b/pkgs/build-support/fetchurl/builder.sh
index 530864742f60..f9bc8b602f4c 100644
--- a/pkgs/build-support/fetchurl/builder.sh
+++ b/pkgs/build-support/fetchurl/builder.sh
@@ -12,6 +12,7 @@ curl=(
     curl
     --location
     --max-redirs 20
+    --retry 3
     --disable-epsv
     --cookie-jar cookies
     --insecure
