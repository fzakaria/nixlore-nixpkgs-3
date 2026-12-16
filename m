From: "TheBadFella" <19318225+TheBadFella@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pinchflat-ngx: 2026.11.2 -> 2026.12.0
Date: Wed, 16 Dec 2026 02:06:53 +0000
Message-ID: <603031.patch.0a8e03d23c1f@nixpkgs.nixlore.dev>
In-Reply-To: <603031@nixpkgs.nixlore.dev>
References: <603031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603031/commits/0a8e03d23c1fd9f51256eeffe92ceb98b7f46dcc
X-GitHub-Login: TheBadFella
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216020653.Lrojwamhfaig0RZPdP1sXHTaEk5cY3g7HjbjSr_lVZU@z>

Assisted-by: OpenAI Codex (GPT-6.2-Sol)
---
 pkgs/by-name/pi/pinchflat-ngx/package.nix | 22 +++++++++++++++++-----
 1 file changed, 17 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/pi/pinchflat-ngx/package.nix b/pkgs/by-name/pi/pinchflat-ngx/package.nix
index 7cd140671fba..f727bc8f298d 100644
--- a/pkgs/by-name/pi/pinchflat-ngx/package.nix
+++ b/pkgs/by-name/pi/pinchflat-ngx/package.nix
@@ -1,27 +1,32 @@
 {
   apprise,
-  beamPackages,
+  beam29Packages,
   esbuild,
   fetchFromGitHub,
   fetchYarnDeps,
+  ffmpeg,
   fixup-yarn-lock,
   lib,
   nix-update-script,
   nodejs,
+  quickjs-ng,
   sqlite,
   tailwindcss_4,
   yarn,
   yt-dlp,
 }:
+let
+  beamPackages = beam29Packages.overrideScope (final: _: { elixir = final.elixir_1_20; });
+in
 beamPackages.mixRelease rec {
   pname = "pinchflat-ngx";
-  version = "2026.11.2";
+  version = "2026.12.0";
 
   src = fetchFromGitHub {
     owner = "TheBadFella";
     repo = "Pinchflat-NGX";
     tag = version;
-    hash = "sha256-mEEaDkrlZCd26lsqjh5xILxVsjtZySpjjf8Sy1OVMu0=";
+    hash = "sha256-OcQNw35wAURCZ0jds5rTHJUj/A3JI/5jSJu3T/0/d8U=";
   };
 
   # force compile exqlite using our version
@@ -34,13 +39,13 @@ beamPackages.mixRelease rec {
   mixFodDeps = beamPackages.fetchMixDeps {
     pname = "mix-deps-${pname}";
     inherit src version;
-    hash = "sha256-K+iC2H1O4MI9dJenq9/8jFX6LO/nLV28fbsZ35DjaDw=";
+    hash = "sha256-ZeOuHPP2DA73WzbhAgqE803cAuM9y2NcSu7VGGRuEKw=";
   };
   removeCookie = false;
 
   yarnOfflineCache = fetchYarnDeps {
     yarnLock = "${src}/assets/yarn.lock";
-    hash = "sha256-pPXESvQCAuvNfCu/9xC90+IUxx2CGlSGPzw7kdQx/Vo=";
+    hash = "sha256-BOXmeQxbcPG7FUT9kgakHEnazW6F/vXX6z/OMwnG1zs=";
   };
 
   nativeBuildInputs = [
@@ -52,6 +57,10 @@ beamPackages.mixRelease rec {
   postPatch = ''
     substituteInPlace config/config.exs --replace-fail 'config :esbuild,' 'config :esbuild, path: "${lib.getExe esbuild}",'
     substituteInPlace config/config.exs --replace-fail 'config :tailwind,' 'config :tailwind, path: "${lib.getExe tailwindcss_4}",'
+    substituteInPlace lib/pinchflat/downloading/quality_option_builder.ex \
+      --replace-fail /opt/pinchflat-ngx/yt-dlp-app-plugins "$out/share/pinchflat-ngx/yt-dlp-app-plugins"
+    substituteInPlace lib/pinchflat/yt_dlp/command_runner.ex \
+      --replace-fail /usr/local/bin/qjs "${lib.getExe quickjs-ng}"
   '';
 
   postBuild = ''
@@ -64,9 +73,12 @@ beamPackages.mixRelease rec {
     mix do deps.loadpaths --no-deps-check, tailwind default --minify + esbuild default --minify + phx.digest
   '';
   postInstall = ''
+    mkdir -p "$out/share/pinchflat-ngx"
+    cp -R docker/yt-dlp-app-plugins "$out/share/pinchflat-ngx/"
     wrapProgram $out/bin/pinchflat --prefix PATH : ${
       lib.makeBinPath [
         apprise
+        ffmpeg
         yt-dlp
       ]
     }
