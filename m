From: "Rodney Lorrimar" <dev@rodney.id.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] buildkite-agent: enable building on darwin
Date: Fri, 16 Feb 2018 11:44:58 +0000
Message-ID: <35034.patch.6bf4b88d2d7e@nixpkgs.nixlore.dev>
In-Reply-To: <35034@nixpkgs.nixlore.dev>
References: <35034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35034/commits/6bf4b88d2d7e875527aab42f284dad8cb011ab0e
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/continuous-integration/buildkite-agent/default.nix    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/continuous-integration/buildkite-agent/default.nix b/pkgs/development/tools/continuous-integration/buildkite-agent/default.nix
index 10d4a3f0f283..e8444aad79f8 100644
--- a/pkgs/development/tools/continuous-integration/buildkite-agent/default.nix
+++ b/pkgs/development/tools/continuous-integration/buildkite-agent/default.nix
@@ -38,6 +38,6 @@ stdenv.mkDerivation rec {
     homepage = https://buildkite.com/docs/agent;
     license = stdenv.lib.licenses.mit;
     maintainers = [ stdenv.lib.maintainers.pawelpacana ];
-    platforms = stdenv.lib.platforms.linux;
+    platforms = stdenv.lib.platforms.unix;
   };
 }
