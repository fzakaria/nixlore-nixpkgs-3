From: "Paul Colomiets" <paul@colomiets.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] my-env: Preserve http_proxy and ftp_proxy variables
Date: Sat, 12 Jul 2014 19:55:08 +0000
Message-ID: <3257.patch.fea8454d3515@nixpkgs.nixlore.dev>
In-Reply-To: <3257@nixpkgs.nixlore.dev>
References: <3257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3257/commits/fea8454d3515dbb5bb45be8763b34ad33342e705
X-GitHub-Login: tailhook
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are few build scripts which set them to `nodtd.invalid` to disable
downloading files by buildscript. But for user environment we should
restore original values
---
 pkgs/misc/my-env/loadenv.sh | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/misc/my-env/loadenv.sh b/pkgs/misc/my-env/loadenv.sh
index 1aab4ac0208f..2a990e8685c3 100644
--- a/pkgs/misc/my-env/loadenv.sh
+++ b/pkgs/misc/my-env/loadenv.sh
@@ -2,6 +2,8 @@
 
 OLDPATH="$PATH"
 OLDTZ="$TZ"
+OLD_http_proxy="$http_proxy"
+OLD_ftp_proxy="$http_proxy"
 source @myenvpath@
 
 PATH="$PATH:$OLDPATH"
@@ -10,6 +12,8 @@ export NIX_MYENV_NAME="@name@"
 export buildInputs
 export NIX_STRIP_DEBUG=0
 export TZ="$OLDTZ"
+export http_proxy="$OLD_http_proxy"
+export ftp_proxy="$OLD_ftp_proxy"
 
 if test $# -gt 0; then
     exec "$@"
