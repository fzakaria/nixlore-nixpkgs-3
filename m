From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] stdenv cross adapater: Remove old `extraBuildInputs`
Date: Thu, 21 Sep 2017 19:17:48 +0000
Message-ID: <29646.patch.3af3d6efc234@nixpkgs.nixlore.dev>
In-Reply-To: <29646@nixpkgs.nixlore.dev>
References: <29646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29646/commits/3af3d6efc23400613ef9301dfa67220b9e8ff647
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They, unlike their native counterparts, run on the wrong platform and
are therefore invalid.
---
 pkgs/stdenv/adapters.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
index b79ada60b3fd..25ee9adfd9d9 100644
--- a/pkgs/stdenv/adapters.nix
+++ b/pkgs/stdenv/adapters.nix
@@ -70,6 +70,7 @@ rec {
         cc overrides;
 
       allowedRequisites = null;
+      extraBuildInputs = [ ]; # Old ones run on wrong platform
     };
   in stdenv // {
     mkDerivation =
