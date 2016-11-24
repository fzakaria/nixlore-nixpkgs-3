From: "Lazar Bodor" <lazar.bodor@ga.gov.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dockerTools: rsync contents with -keep-dirlinks
Date: Thu, 24 Nov 2016 02:38:58 +0000
Message-ID: <20674.patch.186ed3bf8f2e@nixpkgs.nixlore.dev>
In-Reply-To: <20674@nixpkgs.nixlore.dev>
References: <20674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20674/commits/186ed3bf8f2ef0454991025d0d09c2872580d63d
X-GitHub-Login: lbodor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/docker/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
index 21e0d2b5128a..27575053954f 100644
--- a/pkgs/build-support/docker/default.nix
+++ b/pkgs/build-support/docker/default.nix
@@ -247,7 +247,7 @@ rec {
         echo "Adding contents..."
         for item in $contents; do
           echo "Adding $item"
-          rsync -a $item/ layer/
+          rsync -ak $item/ layer/
         done
       else
         echo "No contents to add to layer."
@@ -310,7 +310,7 @@ rec {
         echo "Adding contents..."
         for item in ${toString contents}; do
           echo "Adding $item..."
-          rsync -a $item/ layer/
+          rsync -ak $item/ layer/
         done
       '';
 
