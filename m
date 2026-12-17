From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libeufin: fix download URL
Date: Thu, 17 Dec 2026 10:00:43 +0000
Message-ID: <603615.patch.935bf3ae46dd@nixpkgs.nixlore.dev>
In-Reply-To: <603615@nixpkgs.nixlore.dev>
References: <603615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603615/commits/935bf3ae46dd0d2817ad609baea8384a36e7e9ef
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

git-www.taler.net is reporting 402 "Payment required", while
git.taler.net is loading and produces the same output hash.
---
 pkgs/by-name/li/libeufin/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libeufin/package.nix b/pkgs/by-name/li/libeufin/package.nix
index e6bb25489684..16e128d8670c 100644
--- a/pkgs/by-name/li/libeufin/package.nix
+++ b/pkgs/by-name/li/libeufin/package.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "1.3.0";
 
   src = fetchgit {
-    url = "https://git-www.taler.net/libeufin.git/";
+    url = "https://git.taler.net/libeufin.git/";
     tag = "v${finalAttrs.version}";
     hash = "sha256-bt1NBoiN52CX2Itg8lQ/b0V/MZulBTaD8luNlH4Mwss=";
     fetchSubmodules = true;
