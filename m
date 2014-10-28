From: "Wout Mertens" <Wout.Mertens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv: Prevent issues like #4266
Date: Tue, 28 Oct 2014 22:17:29 +0000
Message-ID: <4709.patch.f7192887432c@nixpkgs.nixlore.dev>
In-Reply-To: <4709@nixpkgs.nixlore.dev>
References: <4709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4709/commits/f7192887432cc7ca8feb1091f7880f65bb3bfb29
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't preserve hardlinks, and instead use reflinks if they're available.
---
 pkgs/stdenv/generic/setup.sh | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 24deac21c59f..fdf5952c2334 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -463,7 +463,9 @@ _defaultUnpack() {
     if [ -d "$fn" ]; then
 
         stripHash "$fn"
-        cp -prd --no-preserve=timestamps "$fn" $strippedName
+	# We can't preserve hardlinks because they may have been introduced by
+	# store optimization, which might break things in the build
+        cp -pr --reflink=auto --no-preserve=timestamps "$fn" $strippedName
 
     else
 
