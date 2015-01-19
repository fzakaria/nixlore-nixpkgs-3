From: "Dario Bertini" <dario.bertini@nccgroup.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hoogle-local-wrapper should quote the command argument
Date: Mon, 19 Jan 2015 13:23:39 +0000
Message-ID: <5852.patch.ddb32dcb7ebd@nixpkgs.nixlore.dev>
In-Reply-To: <5852@nixpkgs.nixlore.dev>
References: <5852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5852/commits/ddb32dcb7ebd1cb6a84a0d6083c3e421b21e3d07
X-GitHub-Login: berdario
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/haskell/hoogle/hoogle-local-wrapper.sh            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/haskell/hoogle/hoogle-local-wrapper.sh b/pkgs/development/libraries/haskell/hoogle/hoogle-local-wrapper.sh
index 970c0e6845e5..13ea889119c3 100644
--- a/pkgs/development/libraries/haskell/hoogle/hoogle-local-wrapper.sh
+++ b/pkgs/development/libraries/haskell/hoogle/hoogle-local-wrapper.sh
@@ -3,4 +3,4 @@
 COMMAND=$1
 shift
 HOOGLE_DOC_PATH=@out@/share/hoogle/doc exec @hoogle@/bin/hoogle \
-    $COMMAND -d @out@/share/hoogle "$@"
+    "$COMMAND" -d @out@/share/hoogle "$@"
