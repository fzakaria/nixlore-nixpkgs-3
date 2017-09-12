From: "Ruben Maher" <r@rkm.id.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nextcloud-client: enable parallel building
Date: Tue, 12 Sep 2017 00:19:36 +0000
Message-ID: <29256.patch.4ce18c836759@nixpkgs.nixlore.dev>
In-Reply-To: <29256@nixpkgs.nixlore.dev>
References: <29256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29256/commits/4ce18c836759619167f76e76f6548127617261ea
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So that the client can build faster.
---
 pkgs/applications/networking/nextcloud-client/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/nextcloud-client/default.nix b/pkgs/applications/networking/nextcloud-client/default.nix
index c42fdf6fc1e6..aa6bb6d884c7 100644
--- a/pkgs/applications/networking/nextcloud-client/default.nix
+++ b/pkgs/applications/networking/nextcloud-client/default.nix
@@ -16,6 +16,8 @@ stdenv.mkDerivation rec {
   buildInputs = [ qtbase qtwebkit qtkeychain sqlite ]
     ++ stdenv.lib.optional stdenv.isLinux inotify-tools;
 
+  enableParallelBuilding = true;
+
   dontUseCmakeBuildDir = true;
 
   cmakeDir = "client";
