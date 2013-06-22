From: "Moritz Ulrich" <moritz@tarn-vedra.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/47] Remove tarball target.
Date: Sat, 22 Jun 2013 00:04:46 +0000
Message-ID: <664.patch.6cfc107a7d9b@nixpkgs.nixlore.dev>
In-Reply-To: <664@nixpkgs.nixlore.dev>
References: <664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/664/commits/6cfc107a7d9bd20b3b0cdc53669859f990a418bf
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Moritz Ulrich <moritz@tarn-vedra.de>
---
 pkgs/top-level/release-emacs.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/top-level/release-emacs.nix b/pkgs/top-level/release-emacs.nix
index 94a87bc5b3a7..24eae1d9142b 100644
--- a/pkgs/top-level/release-emacs.nix
+++ b/pkgs/top-level/release-emacs.nix
@@ -22,10 +22,6 @@ let
           attrset)));
 
 in
-{
-
-  tarball = import ./make-tarball.nix;
-
-} // (mapTestOn rec {
+(mapTestOn rec {
   emacs24Packages = jobsForDerivations pkgs.emacs24Packages;
 })
