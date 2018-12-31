From: "Tal Walter" <talw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dropbox: 55.4.171 -> 63.4.107 (#53062)
Date: Mon, 31 Dec 2018 02:56:20 +0000
Message-ID: <53102.patch.a3410cf10435@nixpkgs.nixlore.dev>
In-Reply-To: <53102@nixpkgs.nixlore.dev>
References: <53102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53102/commits/a3410cf1043585a72e87f3f85a38277c89e11286
X-GitHub-Login: talw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dropbox version 55.4.171 is too old which results in an error when doing
the initial account linking.

(cherry picked from commit d5dbfad91add6a0e51fd7619322b5382b8ad7074)
Reason: To have a usable dropbox package for the next release.
---
 pkgs/applications/networking/dropbox/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/dropbox/default.nix b/pkgs/applications/networking/dropbox/default.nix
index 23ceb23746c5..8da7e71193bb 100644
--- a/pkgs/applications/networking/dropbox/default.nix
+++ b/pkgs/applications/networking/dropbox/default.nix
@@ -7,7 +7,7 @@ assert lib.elem stdenv.hostPlatform.system platforms;
 # Dropbox client to bootstrap installation.
 # The client is self-updating, so the actual version may be newer.
 let
-  version = "55.4.171";
+  version = "63.4.107";
 
   arch = {
     "x86_64-linux" = "x86_64";
