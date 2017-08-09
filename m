From: "Diego Pino Garcia" <dpino@igalia.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix ruby built
Date: Wed, 09 Aug 2017 18:32:10 +0000
Message-ID: <28083.patch.79371eb5ce08@nixpkgs.nixlore.dev>
In-Reply-To: <28083@nixpkgs.nixlore.dev>
References: <28083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28083/commits/79371eb5ce088b467f12a358f3b4c3818e6db0be
X-GitHub-Login: dpino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/ruby/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
index f3d4ae4bb00e..aba08adb127e 100644
--- a/pkgs/development/interpreters/ruby/default.nix
+++ b/pkgs/development/interpreters/ruby/default.nix
@@ -49,12 +49,12 @@ let
           rev    = tag;
           sha256 = sha256.git;
         } else fetchurl {
-          url = "http://cache.ruby-lang.org/pub/ruby/${ver.majMin}/ruby-${ver}.tar.gz";
+          url = "http://cache.ruby-lang.org/pub/ruby/${ver.majMin}/ruby-${ver.majMinTiny}.tar.gz";
           sha256 = sha256.src;
         };
       in
       stdenv.mkDerivation rec {
-        name = "ruby-${version}";
+        name = "ruby-${ver.majMinTiny}";
 
         srcs = [ rubySrc rubygemsSrc ];
         sourceRoot =
