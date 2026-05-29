From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] unittestCheckHook: fix comment position
Date: Fri, 29 May 2026 05:29:03 +0000
Message-ID: <525430.patch.562184c1dd10@nixpkgs.nixlore.dev>
In-Reply-To: <525430@nixpkgs.nixlore.dev>
References: <525430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525430/commits/562184c1dd1041cb60cb81a6630452ee6ed85091
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python/hooks/unittest-check-hook.sh            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/hooks/unittest-check-hook.sh b/pkgs/development/interpreters/python/hooks/unittest-check-hook.sh
index ba71a2f57f34..c0d01f4d955f 100644
--- a/pkgs/development/interpreters/python/hooks/unittest-check-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/unittest-check-hook.sh
@@ -9,11 +9,11 @@ unittestCheckPhase() {
 
   local -a flagsArray=()
 
-  # Compatibility layer to the obsolete unittestFlagsArray
   if [[ -z "${dontUseUnittestDiscover-}" ]]; then
     flagsArray+=("discover")
   fi
 
+  # Compatibility layer to the obsolete unittestFlagsArray
   eval "flagsArray+=(${unittestFlagsArray[*]-})"
 
   concatTo flagsArray unittestFlags
