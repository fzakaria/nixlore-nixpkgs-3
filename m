From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zsh-5.6: add math.h include
Date: Sun, 09 Sep 2018 22:59:57 +0000
Message-ID: <46452.patch.5296d533b944@nixpkgs.nixlore.dev>
In-Reply-To: <46452@nixpkgs.nixlore.dev>
References: <46452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46452/commits/5296d533b944eca244c8d3a6b2c96a2bc7e09942
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/zsh/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/shells/zsh/default.nix b/pkgs/shells/zsh/default.nix
index 100657312da0..fb7d887bfe1f 100644
--- a/pkgs/shells/zsh/default.nix
+++ b/pkgs/shells/zsh/default.nix
@@ -18,6 +18,10 @@ stdenv.mkDerivation {
     sha256 = "1vik7s3q5hvazvgw4jm4b90qlk6zcry0s314xw1liarspkd721g3";
   };
 
+  postPatch = ''
+    sed -i -e 's,#include "builtin.pro",\0\n#include <math.h>,' Src/builtin.c
+  '';
+
   buildInputs = [ ncurses pcre ];
 
   configureFlags = [
