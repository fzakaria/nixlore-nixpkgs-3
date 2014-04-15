From: "Alexander Kjeldaas" <ak@formalprivacy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/40] Fix typo/breakage in setup.sh
Date: Tue, 15 Apr 2014 14:02:24 +0000
Message-ID: <2281.patch.f15d234451ce@nixpkgs.nixlore.dev>
In-Reply-To: <2281@nixpkgs.nixlore.dev>
References: <2281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2281/commits/f15d234451ce036254e559191f394bdff4bd5c8f
X-GitHub-Login: alexanderkjeldaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/setup.sh | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 58263e39e0b1..d0e41fb91591 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -104,8 +104,7 @@ fi
 # The following example sets the time to 1 for gcc and date
 # FAKETIME="1970-01-01\ 00:00:01"
 # FAKETIME_ONLY_CMDS="gcc,date"
-if [ "$NIX_ENFORCE_PURITY" = "1" -a -n "@libfaketime@" -a
-     -n "$useFakeTime" ]; then
+if [ "$NIX_ENFORCE_PURITY" = "1" -a -n "@libfaketime@" -a -n "$useFakeTime" ]; then
     makePreloads=(${makePreloads[@]} LD_PRELOAD=@libfaketime@/lib/libfaketime.so.1)
 fi
 
