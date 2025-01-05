From: "sanana" <umutinanerdogan@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] libc: remove outdated comment
Date: Sun, 05 Jan 2025 09:47:54 +0000
Message-ID: <371092.patch.23cb800370ec@nixpkgs.nixlore.dev>
In-Reply-To: <371092@nixpkgs.nixlore.dev>
References: <371092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371092/commits/23cb800370ec1a5a786ee8dcd9e84594f88e59d6
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This hack was removed recently. The comment doesn't describe anything
useful now.
---
 pkgs/top-level/all-packages.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9cfc58cbe7a4..6a1ca983f227 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5112,8 +5112,6 @@ with pkgs;
   libc =
     let
       inherit (stdenv.hostPlatform) libc;
-      # libc is hackily often used from the previous stage. This `or`
-      # hack fixes the hack, *sigh*.
     in
     if libc == null then
       null
