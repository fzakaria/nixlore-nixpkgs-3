From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] homebox: modify nuxt to enable reproducible builds
Date: Tue, 22 Dec 2026 19:39:01 +0000
Message-ID: <606089.patch.63706e159898@nixpkgs.nixlore.dev>
In-Reply-To: <606089@nixpkgs.nixlore.dev>
References: <606089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606089/commits/63706e15989849918d9010c44a6612e546b20328
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: GitHub Copilot:gpt-6.2-astra
---
 pkgs/by-name/ho/homebox/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/ho/homebox/package.nix b/pkgs/by-name/ho/homebox/package.nix
index ae0071014543..d81d12d6fe62 100644
--- a/pkgs/by-name/ho/homebox/package.nix
+++ b/pkgs/by-name/ho/homebox/package.nix
@@ -51,6 +51,15 @@ buildGoModule {
   preBuild = ''
     pushd ../frontend
 
+    # Nuxt embeds a random build ID and wall-clock timestamps in its manifest and prerendered pages.
+    echo "buildId=$(echo ${src.outputHash} | base64)" >> .nuxtrc
+    nitro="$(realpath node_modules/nuxt)/../@nuxt/nitro-server/dist"
+    timestamp=$((SOURCE_DATE_EPOCH * 1000))
+    substituteInPlace "$nitro/index.mjs" \
+      --replace-fail 'const buildTimestamp = Date.now();' "const buildTimestamp = $timestamp;"
+    substituteInPlace "$nitro/runtime/utils/renderer/app.mjs" \
+      --replace-fail 'ssrContext.payload.prerenderedAt = Date.now();' "ssrContext.payload.prerenderedAt = $timestamp;"
+
     pnpm build
 
     popd
