From: "Jason Ziglar" <jpz@vt.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Modifying nanomsg to build under unix, to support Mac OS X.
Date: Wed, 03 Feb 2016 03:44:46 +0000
Message-ID: <12784.patch.00a947459481@nixpkgs.nixlore.dev>
In-Reply-To: <12784@nixpkgs.nixlore.dev>
References: <12784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12784/commits/00a94745948159700516e559cc0cf5e6c69429a3
X-GitHub-Login: jasedit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/nanomsg/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/nanomsg/default.nix b/pkgs/development/libraries/nanomsg/default.nix
index 4d9e49a54d92..89fdd334f954 100644
--- a/pkgs/development/libraries/nanomsg/default.nix
+++ b/pkgs/development/libraries/nanomsg/default.nix
@@ -18,6 +18,6 @@ stdenv.mkDerivation rec {
     description= "Socket library that provides several common communication patterns";
     homepage = http://nanomsg.org/;
     license = licenses.mit;
-    platforms = platforms.linux;
+    platforms = platforms.unix;
   };
 }
