From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] arcanist: add fgaz to maintainers
Date: Mon, 21 Dec 2026 15:49:43 +0000
Message-ID: <605591.patch.8cc7f14f292a@nixpkgs.nixlore.dev>
In-Reply-To: <605591@nixpkgs.nixlore.dev>
References: <605591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605591/commits/8cc7f14f292a4e65bb2f7c2a748c4e43036cf601
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arcanist/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ar/arcanist/package.nix b/pkgs/by-name/ar/arcanist/package.nix
index d4aa8c839756..92c76917a5b3 100644
--- a/pkgs/by-name/ar/arcanist/package.nix
+++ b/pkgs/by-name/ar/arcanist/package.nix
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
   # The phorgeit fork is the maintained continuation of the upstream
   # (archived) phacility/arcanist.
   src = fetchgit {
-    url = "https://we.phorgee.it/source/arcanist.git";
+    url = "https://we.phorge.it/source/arcanist.git";
     tag = finalAttrs.version;
     hash = "sha256-6W6JXvWP8r75tLkD2zY/0CqGxoPyVciT5SuGh78BQg8=";
   };
@@ -101,6 +101,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Command line interface to Phorge and Phabricator";
     homepage = "https://we.phorge.it/";
     license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fgaz ];
     platforms = lib.platforms.unix;
     mainProgram = "arc";
   };
