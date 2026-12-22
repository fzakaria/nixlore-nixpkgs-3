From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] taradino: add darwin app bundle
Date: Tue, 22 Dec 2026 12:58:42 +0000
Message-ID: <605977.patch.210ff514690b@nixpkgs.nixlore.dev>
In-Reply-To: <605977@nixpkgs.nixlore.dev>
References: <605977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605977/commits/210ff514690b5fd18f27e3ab6dfae26981516f95
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/ta/taradino/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ta/taradino/package.nix b/pkgs/by-name/ta/taradino/package.nix
index bebe8ad21e9f..5fb8f897a5e5 100644
--- a/pkgs/by-name/ta/taradino/package.nix
+++ b/pkgs/by-name/ta/taradino/package.nix
@@ -5,6 +5,7 @@
   nix-update-script,
   ninja,
   cmake,
+  desktopToDarwinBundle,
   fluidsynth,
   libsndfile,
   pkg-config,
@@ -33,7 +34,8 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
     ninja
     pkg-config
-  ];
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ desktopToDarwinBundle ];
 
   buildInputs = [
     fluidsynth
