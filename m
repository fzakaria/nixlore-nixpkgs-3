From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/30] hydra: update XML paths
Date: Mon, 16 Oct 2017 00:44:07 +0000
Message-ID: <30457.patch.9e3e96bd7826@nixpkgs.nixlore.dev>
In-Reply-To: <30457@nixpkgs.nixlore.dev>
References: <30457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30457/commits/9e3e96bd7826814eec2d5ac50e091847d990819d
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/hydra/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/hydra/default.nix b/pkgs/development/tools/misc/hydra/default.nix
index 2ac7ef4593c1..e6d0971a5f6a 100644
--- a/pkgs/development/tools/misc/hydra/default.nix
+++ b/pkgs/development/tools/misc/hydra/default.nix
@@ -102,7 +102,7 @@ in releaseTools.nixBuild rec {
     (cd $sourceRoot && (git ls-files -o --directory | xargs -r rm -rfv)) || true
   '';
 
-  configureFlags = [ "--with-docbook-xsl=${docbook_xsl}/xml/xsl/docbook" ];
+  configureFlags = [ "--with-docbook-xsl=${docbook_xsl}/share/xml/docbook-xsl" ];
 
   shellHook = ''
     PATH=$(pwd)/src/script:$(pwd)/src/hydra-eval-jobs:$(pwd)/src/hydra-queue-runner:$(pwd)/src/hydra-evaluator:$PATH
