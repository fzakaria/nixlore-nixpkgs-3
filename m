From: "Michael Alan Dorman" <mdorman@ironicdesign.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add temporary patches for gitlib-libgit2 and git-monitor
Date: Sat, 25 Apr 2015 18:20:35 +0000
Message-ID: <7569.patch.1c93189db25f@nixpkgs.nixlore.dev>
In-Reply-To: <7569@nixpkgs.nixlore.dev>
References: <7569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7569/commits/1c93189db25f54855039133764f1f55f759abddb
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These (small, fairly obvious) patches have been submitted to the
upstream author as https://github.com/jwiegley/gitlib/pull/44, so this
is just to fix things up until they make it to hackage.
---
 .../haskell-modules/configuration-ghc-7.10.x.nix       | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-7.10.x.nix b/pkgs/development/haskell-modules/configuration-ghc-7.10.x.nix
index 386ea60bea44..f1c4228254bf 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-7.10.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-7.10.x.nix
@@ -126,6 +126,16 @@ self: super: {
     url = "https://patch-diff.githubusercontent.com/raw/mokus0/dependent-sum-template/pull/4.patch";
     sha256 = "1yb1ny4ckl4d3sf4xnvpbsa9rw2dficzgipijs5s3729dnsc3rb0";
   });
+  gitlib-libgit2 = appendPatch super.gitlib-libgit2 (pkgs.fetchpatch {
+    url = "https://github.com/mdorman/gitlib/commit/9acc64e97a7faefdae7d73bdc62ff6acaacda6fc.patch";
+    sha256 = "14gvavhnqf10n8b4f8pnr2zbq7smpkrvnkkl7ib5ix61i08ir89a";
+    stripLen = 1;
+  });
+  git-monitor = appendPatch super.git-monitor (pkgs.fetchpatch {
+    url = "https://github.com/mdorman/gitlib/commit/4f0944db2b4725e52b615ead8c28a1a925ce6c4a.patch";
+    sha256 = "14r8mqdrf7db6fcayf9i23lmrqm7ix2p5hjr77zs6zipb3k5ybxi";
+    stripLen = 1;
+  });
   mueval = appendPatch super.mueval (pkgs.fetchpatch {
     url = "https://patch-diff.githubusercontent.com/raw/gwern/mueval/pull/10.patch";
     sha256 = "1gs8p89d1qsrd1qycbhf6kv4qw0sbb8m6dy106dqkmdzcjzcyq74";
