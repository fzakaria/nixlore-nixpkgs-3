From: "Alexander Kjeldaas" <ak@formalprivacy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/40] When useFakeTime, set FAKETIME unless set.
Date: Tue, 15 Apr 2014 14:02:27 +0000
Message-ID: <2281.patch.673415edf8e4@nixpkgs.nixlore.dev>
In-Reply-To: <2281@nixpkgs.nixlore.dev>
References: <2281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2281/commits/673415edf8e44817a22447144de91a5b7ec4a7fc
X-GitHub-Login: alexanderkjeldaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/setup.sh | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index d0e41fb91591..0e7bfd656de7 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -105,7 +105,14 @@ fi
 # FAKETIME="1970-01-01\ 00:00:01"
 # FAKETIME_ONLY_CMDS="gcc,date"
 if [ "$NIX_ENFORCE_PURITY" = "1" -a -n "@libfaketime@" -a -n "$useFakeTime" ]; then
-    makePreloads=(${makePreloads[@]} LD_PRELOAD=@libfaketime@/lib/libfaketime.so.1)
+    makePreloads=("${makePreloads[@]}" LD_PRELOAD=@libfaketime@/lib/libfaketime.so.1)
+    if [ -z "$FAKETIME" ]; then
+        export FAKETIME="1970-01-01 00:00:01"
+    fi
+    echo "using libfaketime: FAKETIME_SKIP_CMDS:'$FAKETIME_SKIP_CMDS'"
+    echo "using libfaketime: FAKETIME_ONLY_CMDS:'$FAKETIME_ONLY_CMDS'"
+    echo "using libfaketime: FAKETIME_ONLY_CMDS:'$FAKETIME_ONLY_CMDS'"
+    echo "using libfaketime: FAKETIME:'$FAKETIME'"
 fi
 
 # Execute the pre-hook.
