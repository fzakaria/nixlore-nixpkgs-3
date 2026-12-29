From: "LucasFA" <23667494+LucasFA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libinput: fix evaluation on BSD
Date: Tue, 29 Dec 2026 16:26:28 +0000
Message-ID: <608997.patch.5e231a6d02dd@nixpkgs.nixlore.dev>
In-Reply-To: <608997@nixpkgs.nixlore.dev>
References: <608997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608997/commits/5e231a6d02dd7dc4b929c99e2d750593ad20217b
X-GitHub-Login: LucasFA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lib.mesonOption asserts the arguments to be strings, hence throws when
encountering the package rather than the String.

Assisted-by: Claude Code (Claude Opus 5.6)
---
 pkgs/by-name/li/libinput/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libinput/package.nix b/pkgs/by-name/li/libinput/package.nix
index 1e59ad4ade10..15d6b9641ea4 100644
--- a/pkgs/by-name/li/libinput/package.nix
+++ b/pkgs/by-name/li/libinput/package.nix
@@ -131,7 +131,7 @@ stdenv.mkDerivation (finalAttrs: {
     "--libexecdir=${placeholder "bin"}/libexec"
   ]
   ++ lib.optionals stdenv.hostPlatform.isBSD [
-    (lib.mesonOption "epoll-dir" epoll-shim)
+    (lib.mesonOption "epoll-dir" "${epoll-shim}")
   ];
 
   doCheck = testsSupport && stdenv.hostPlatform == stdenv.buildPlatform;
