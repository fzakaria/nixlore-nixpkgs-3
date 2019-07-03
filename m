From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bundlerApp: do not quote so we can use wildcards
Date: Wed, 03 Jul 2019 09:30:29 +0000
Message-ID: <64238.patch.6ad249a62adb@nixpkgs.nixlore.dev>
In-Reply-To: <64238@nixpkgs.nixlore.dev>
References: <64238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64238/commits/6ad249a62adb280c6872f77ec8052978cb9345e5
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ruby-modules/bundler-app/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ruby-modules/bundler-app/default.nix b/pkgs/development/ruby-modules/bundler-app/default.nix
index f8843c615821..f160513bf6da 100644
--- a/pkgs/development/ruby-modules/bundler-app/default.nix
+++ b/pkgs/development/ruby-modules/bundler-app/default.nix
@@ -49,7 +49,7 @@ let
 in
   runCommand basicEnv.name cmdArgs ''
     mkdir -p $out/bin
-    ${(lib.concatMapStrings (x: "ln -s '${basicEnv}/bin/${x}' $out/bin/${x};\n") exes)}
+    ${(lib.concatMapStrings (x: "ln -s ${basicEnv}/bin/${x} $out/bin/;\n") exes)}
     ${(lib.concatMapStrings (s: "makeWrapper $out/bin/$(basename ${s}) $srcdir/${s} " +
                                 "--set BUNDLE_GEMFILE ${basicEnv.confFiles}/Gemfile "+
                                 "--set BUNDLE_PATH ${basicEnv}/${ruby.gemPath} "+
