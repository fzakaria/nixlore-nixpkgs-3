From: "Christoph Neidahl" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] palemoon: Silence build notification attempt
Date: Sat, 21 Sep 2019 10:45:57 +0000
Message-ID: <69206.patch.0d6c6901a9fb@nixpkgs.nixlore.dev>
In-Reply-To: <69206@nixpkgs.nixlore.dev>
References: <69206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69206/commits/0d6c6901a9fba299f06c7af84d7d18630bafa96f
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Envvar MOZ_NOSPAM should stop attempts to do build notifications.
---
 pkgs/applications/networking/browsers/palemoon/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/browsers/palemoon/default.nix b/pkgs/applications/networking/browsers/palemoon/default.nix
index 51fbaaafbb83..35fd750b9e02 100644
--- a/pkgs/applications/networking/browsers/palemoon/default.nix
+++ b/pkgs/applications/networking/browsers/palemoon/default.nix
@@ -55,6 +55,7 @@ in stdenv.mkDerivation rec {
   configurePhase = ''
     export MOZBUILD_STATE_PATH=$(pwd)/mozbuild
     export MOZCONFIG=$(pwd)/mozconfig
+    export MOZ_NOSPAM=1
     export builddir=$(pwd)/pmbuild
 
     echo > $MOZCONFIG "
