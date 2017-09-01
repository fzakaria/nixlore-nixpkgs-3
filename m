From: "Ignat Loskutov" <ignat.loskutov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grml-zsh-config: generalize support to unix systems
Date: Fri, 01 Sep 2017 08:40:57 +0000
Message-ID: <28814.patch.9280937cd4c9@nixpkgs.nixlore.dev>
In-Reply-To: <28814@nixpkgs.nixlore.dev>
References: <28814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28814/commits/9280937cd4c95cb027e316605df04b842f98e7b7
X-GitHub-Login: loskutov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/grml-zsh-config/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/shells/grml-zsh-config/default.nix b/pkgs/shells/grml-zsh-config/default.nix
index a5482ce93cc7..d49e13e1eb35 100644
--- a/pkgs/shells/grml-zsh-config/default.nix
+++ b/pkgs/shells/grml-zsh-config/default.nix
@@ -14,7 +14,8 @@ stdenv.mkDerivation rec {
     sha256 = "1xvv2mnkfqa657w8y4q2zrchhindngdzij9fbalcg1gggz4zdwcm";
   };
 
-  buildInputs = [ zsh coreutils inetutils procps txt2tags ];
+  buildInputs = [ zsh coreutils txt2tags ]
+    ++ optional stdenv.isLinux [ inetutils procps ];
 
   buildPhase = ''
     cd doc
@@ -34,7 +35,7 @@ stdenv.mkDerivation rec {
     description = "grml's zsh setup";
     homepage = http://grml.org/zsh/;
     license = licenses.gpl2;
-    platforms = platforms.linux;
+    platforms = platforms.unix;
     maintainers = with maintainers; [ msteen rvolosatovs ];
   };
 }
