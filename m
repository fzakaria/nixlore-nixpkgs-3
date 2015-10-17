From: "Allan Espinosa" <allan.espinosa@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ruby: adjust the libPath
Date: Sat, 17 Oct 2015 13:30:33 +0000
Message-ID: <10435.patch.c20e79abb996@nixpkgs.nixlore.dev>
In-Reply-To: <10435@nixpkgs.nixlore.dev>
References: <10435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10435/commits/c20e79abb9961d8b72d70dd7cc640558cd6f3a8e
X-GitHub-Login: aespinosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/ruby/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
index 89e0016f98de..185d6619596c 100644
--- a/pkgs/development/interpreters/ruby/default.nix
+++ b/pkgs/development/interpreters/ruby/default.nix
@@ -129,7 +129,7 @@ let
           inherit majorVersion minorVersion teenyVersion patchLevel;
           rubyEngine = "ruby";
           baseRuby = baseruby;
-          libPath = "lib/${versionNoPatch}";
+          libPath = "lib/${rubyEngine}/${versionNoPatch}";
           gemPath = "lib/${rubyEngine}/gems/${versionNoPatch}";
         };
       }
