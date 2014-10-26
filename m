From: "Joel Taylor" <me@joelt.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/71] ruby-dotenv
Date: Sun, 26 Oct 2014 20:10:59 +0000
Message-ID: <4677.patch.763975d2cf38@nixpkgs.nixlore.dev>
In-Reply-To: <4677@nixpkgs.nixlore.dev>
References: <4677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4677/commits/763975d2cf381ff878bef7c5f3fbb2a231dbdf0e
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/ruby/gems.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/interpreters/ruby/gems.nix b/pkgs/development/interpreters/ruby/gems.nix
index 05b03a1237e9..3acf0cc6503c 100644
--- a/pkgs/development/interpreters/ruby/gems.nix
+++ b/pkgs/development/interpreters/ruby/gems.nix
@@ -100,4 +100,15 @@ self = rec {
     name = "terminal-notifier-1.6.1";
     sha256 = "0j14sblviiypzc9vb508ldd78winba4vhnm9nhg3zpq07p3528g7";
   };
+
+  dotenv_deployment = buildRubyGem {
+    name = "dotenv-deployment-0.0.2";
+    sha256 = "1ad66jq9a09qq1js8wsyil97018s7y6x0vzji0dy34gh65sbjz8c";
+  };
+
+  dotenv = buildRubyGem {
+    name = "dotenv-0.11.1";
+    gemPath = [ dotenv_deployment ];
+    sha256 = "09z0y0d6bks7i0sqvd8szfqj9i1kkj01anzly7shi83b3gxhrq9m";
+  };
 }; in self
