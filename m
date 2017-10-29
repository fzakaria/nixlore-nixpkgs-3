From: "Orivej Desh" <orivej@gmx.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] joker: do not install private generators
Date: Sun, 29 Oct 2017 23:54:24 +0000
Message-ID: <30942.patch.a167ea6875ed@nixpkgs.nixlore.dev>
In-Reply-To: <30942@nixpkgs.nixlore.dev>
References: <30942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30942/commits/a167ea6875ed48aab6c4e9cfc537a772b7e7484b
X-GitHub-Login: andrestylianos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/joker/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/interpreters/joker/default.nix b/pkgs/development/interpreters/joker/default.nix
index a0302b5530d5..8906c9c5d249 100644
--- a/pkgs/development/interpreters/joker/default.nix
+++ b/pkgs/development/interpreters/joker/default.nix
@@ -17,6 +17,8 @@ buildGoPackage rec {
 
   dontInstallSrc = true;
 
+  excludedPackages = "gen"; # Do not install private generators.
+
   goDeps = ./deps.nix;
 
   meta = with stdenv.lib; {
