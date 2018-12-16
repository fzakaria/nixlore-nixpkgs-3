From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] fluidsynth: keep version
Date: Sun, 16 Dec 2018 12:16:59 +0000
Message-ID: <52361.patch.6bdcc10767dd@nixpkgs.nixlore.dev>
In-Reply-To: <52361@nixpkgs.nixlore.dev>
References: <52361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52361/commits/6bdcc10767dd0c3c96ad1a3c24b4bae38bea3fe1
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This avoids a mass-rebuild for packages which depend on fluidsynth 2.x.
---
 pkgs/applications/audio/fluidsynth/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/audio/fluidsynth/default.nix b/pkgs/applications/audio/fluidsynth/default.nix
index 8727c49398e4..d40544a0fa40 100644
--- a/pkgs/applications/audio/fluidsynth/default.nix
+++ b/pkgs/applications/audio/fluidsynth/default.nix
@@ -21,6 +21,7 @@ with versionMap.${version};
 
 stdenv.mkDerivation  rec {
   name = "fluidsynth-${fluidsynthVersion}";
+  version = fluidsynthVersion;
 
   src = fetchFromGitHub {
     owner = "FluidSynth";
