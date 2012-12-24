From: =?utf-8?q?Llu=C3=ADs_Batlle_i_Rossell?= <viric@viric.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Changing setup.sh so it can load impure things from the fs into the builder
Date: Mon, 24 Dec 2012 12:42:00 +0000
Message-ID: <228.patch.9b04a0901ae0@nixpkgs.nixlore.dev>
In-Reply-To: <228@nixpkgs.nixlore.dev>
References: <228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228/commits/9b04a0901ae030fd305bb0af51cb93078eb1b97b
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/setup.sh | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index e30b0656e623..d75a7d05b887 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -270,6 +270,10 @@ elif [ "$NIX_BUILD_CORES" -le 0 ]; then
 fi
 export NIX_BUILD_CORES
 
+# Allow impure overrides of environment (distcc, ccache)
+if [ -f /niximpure/impure.sh ]; then
+  . /niximpure/impure.sh
+fi
 
 ######################################################################
 # Misc. helper functions.
