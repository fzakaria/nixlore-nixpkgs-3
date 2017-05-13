From: "Changlin Li" <mail@changlinli.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] git-annex: fix sha256 hash
Date: Sat, 13 May 2017 09:09:23 +0000
Message-ID: <25758.patch.77d3c91cb1c5@nixpkgs.nixlore.dev>
In-Reply-To: <25758@nixpkgs.nixlore.dev>
References: <25758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25758/commits/77d3c91cb1c5e65e135a68651ac687435d81612a
X-GitHub-Login: changlinli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turns out that there's a latent bug where the git-annex hash is
incorrect, but this will not trigger if you already have git-annex
installed and are simply upgrading versions. See #25755 for more
details.
---
 pkgs/development/haskell-modules/configuration-common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index b54a5b72235d..4ce69fbf499b 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -66,7 +66,7 @@ self: super: {
     src = pkgs.fetchgit {
       url = "git://git-annex.branchable.com/";
       rev = "refs/tags/" + drv.version;
-      sha256 = "0irvzwpwxxdy6qs7jj81r6qk7i1gkkqyaza4wcm0phyyn07yh2sz";
+      sha256 = "1bsakzws6wg22ylriqnzqlmrflkx31mrz3s53pab0ysq8l04pwaz";
     };
   }))).override {
     dbus = if pkgs.stdenv.isLinux then self.dbus else null;
