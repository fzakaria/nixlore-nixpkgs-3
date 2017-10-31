From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] strip: strip all in libexec, bin, sbin
Date: Tue, 31 Oct 2017 06:17:12 +0000
Message-ID: <31025.patch.606eebd214c5@nixpkgs.nixlore.dev>
In-Reply-To: <31025@nixpkgs.nixlore.dev>
References: <31025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31025/commits/606eebd214c5dfab1a24a059334a25d94d322798
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/setup-hooks/strip.sh | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/strip.sh b/pkgs/build-support/setup-hooks/strip.sh
index fc4c7bfbaf95..ec097eb42593 100644
--- a/pkgs/build-support/setup-hooks/strip.sh
+++ b/pkgs/build-support/setup-hooks/strip.sh
@@ -23,12 +23,12 @@ _doStrip() {
         if [[ "$dontStrip" || "$flag" ]] || ! type -f "$stripCmd" 2>/dev/null
         then continue; fi
 
-        stripDebugList=${stripDebugList:-lib lib32 lib64 libexec bin sbin}
+        stripDebugList=${stripDebugList:-lib lib32 lib64}
         if [ -n "$stripDebugList" ]; then
             stripDirs "$stripCmd" "$stripDebugList" "${stripDebugFlags:--S}"
         fi
 
-        stripAllList=${stripAllList:-}
+        stripAllList=${stripAllList:-libexec bin sbin}
         if [ -n "$stripAllList" ]; then
             stripDirs "$stripCmd" "$stripAllList" "${stripAllFlags:--s}"
         fi
