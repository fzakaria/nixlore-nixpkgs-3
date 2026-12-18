From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] edumeet-stats-dashboard: init at 0-unstable-2026-12-02
Date: Fri, 18 Dec 2026 12:17:04 +0000
Message-ID: <604189.patch.e1468293a4fa@nixpkgs.nixlore.dev>
In-Reply-To: <604189@nixpkgs.nixlore.dev>
References: <604189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604189/commits/e1468293a4fa72b930e38371a1f65163f22194bf
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Gemini 4 Hydrogen (high)
---
 .../0001-local-roboto-font.patch              | 25 ++++++
 .../0002-package-lock-resolved.patch          | 24 ++++++
 .../ed/edumeet-stats-dashboard/package.nix    | 83 +++++++++++++++++++
 3 files changed, 132 insertions(+)
 create mode 100644 pkgs/by-name/ed/edumeet-stats-dashboard/0001-local-roboto-font.patch
 create mode 100644 pkgs/by-name/ed/edumeet-stats-dashboard/0002-package-lock-resolved.patch
 create mode 100644 pkgs/by-name/ed/edumeet-stats-dashboard/package.nix

diff --git a/pkgs/by-name/ed/edumeet-stats-dashboard/0001-local-roboto-font.patch b/pkgs/by-name/ed/edumeet-stats-dashboard/0001-local-roboto-font.patch
new file mode 100644
index 000000000000..f72aeb4512db
--- /dev/null
+++ b/pkgs/by-name/ed/edumeet-stats-dashboard/0001-local-roboto-font.patch
@@ -0,0 +1,25 @@
+--- a/app/layout.tsx
++++ b/app/layout.tsx
+@@ -1,5 +1,5 @@
+ import type { Metadata } from 'next';
+-import { Roboto } from 'next/font/google';
++import localFont from 'next/font/local';
+ import './globals.css';
+ import { ThemeInitializer } from '@/components/layout/ThemeInitializer';
+ import { TzInitializer } from '@/components/layout/TzInitializer';
+@@ -30,8 +30,12 @@
+  * text blank while the face loads.
+  */
+-const roboto = Roboto({
+-  subsets: ['latin'],
+-  weight: ['300', '400', '500', '700'],
++const roboto = localFont({
++  src: [
++    { path: './fonts/Roboto-Light.ttf', weight: '300', style: 'normal' },
++    { path: './fonts/Roboto-Regular.ttf', weight: '400', style: 'normal' },
++    { path: './fonts/Roboto-Medium.ttf', weight: '500', style: 'normal' },
++    { path: './fonts/Roboto-Bold.ttf', weight: '700', style: 'normal' },
++  ],
+   display: 'swap',
+   variable: '--font-roboto',
+   fallback: ['system-ui', 'sans-serif'],
diff --git a/pkgs/by-name/ed/edumeet-stats-dashboard/0002-package-lock-resolved.patch b/pkgs/by-name/ed/edumeet-stats-dashboard/0002-package-lock-resolved.patch
new file mode 100644
index 000000000000..7554a1705e41
--- /dev/null
+++ b/pkgs/by-name/ed/edumeet-stats-dashboard/0002-package-lock-resolved.patch
@@ -0,0 +1,24 @@
+--- a/package-lock.json
++++ b/package-lock.json
+@@ -1707,7 +1707,9 @@
+           "url": "https://github.com/sponsors/ai"
+         }
+       ],
+-      "license": "CC-BY-4.0"
++      "license": "CC-BY-4.0",
++      "resolved": "https://registry.npmjs.org/caniuse-lite/-/caniuse-lite-1.0.30001788.tgz",
++      "integrity": "sha512-6q8HFp+lOQtcf7wBK+uEenxymVWkGKkjFpCvw5W25cmMwEDU45p1xQFBQv8JDlMMry7eNxyBaR+qxgmTUZkIRQ=="
+     },
+     "node_modules/client-only": {
+       "version": "0.0.1",
+@@ -2505,7 +2507,9 @@
+         "use-sync-external-store": {
+           "optional": true
+         }
+-      }
++      },
++      "resolved": "https://registry.npmjs.org/zustand/-/zustand-5.0.12.tgz",
++      "integrity": "sha512-i77ae3aZq4dhMlRhJVCYgMLKuSiZAaUPAct2AksxQ+gOtimhGMdXljRT21P5BNpeT4kXlLIckvkPM029OljD7g=="
+     }
+   }
+ }
diff --git a/pkgs/by-name/ed/edumeet-stats-dashboard/package.nix b/pkgs/by-name/ed/edumeet-stats-dashboard/package.nix
new file mode 100644
index 000000000000..cc5f38118d92
--- /dev/null
+++ b/pkgs/by-name/ed/edumeet-stats-dashboard/package.nix
@@ -0,0 +1,83 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  nodejs,
+  roboto,
+  nix-update-script,
+  basePath ? "",
+  apiBaseUrl ? "",
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "edumeet-stats-dashboard";
+  version = "0-unstable-2026-12-02";
+
+  src = fetchFromGitHub {
+    owner = "edumeet";
+    repo = "edumeet-stats-dashboard";
+    rev = "0de41f4e4733e655e4f1ba8f0dc547755d0e3bbd";
+    hash = "sha256-yqPdgHoOidFmaFW9Bh0CjpBTOf3oGh/JGkSWSaMnB7o=";
+  };
+
+  npmDepsHash = "sha256-4h+3QzkwO8Dfr3PMOxCVZzxuZLAnPP4m5r/9pthNeOw=";
+
+  patches = [
+    ./0001-local-roboto-font.patch
+    ./0002-package-lock-resolved.patch
+  ];
+
+  env = {
+    NEXT_TELEMETRY_DISABLED = "1";
+    NEXT_PUBLIC_BASE_PATH = basePath;
+    NEXT_PUBLIC_API_BASE_URL = apiBaseUrl;
+  };
+
+  postPatch = ''
+    mkdir -p app/fonts
+    cp ${roboto}/share/fonts/truetype/Roboto-{Light,Regular,Medium,Bold}.ttf app/fonts/
+  '';
+
+  doCheck = true;
+
+  checkPhase = ''
+    runHook preCheck
+
+    npm run typecheck
+    npm test
+
+    runHook postCheck
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/lib/edumeet-stats-dashboard
+    cp -r .next/standalone/. $out/lib/edumeet-stats-dashboard/
+    cp -r public $out/lib/edumeet-stats-dashboard/public
+    cp -r .next/static $out/lib/edumeet-stats-dashboard/.next/static
+
+    makeWrapper ${lib.getExe nodejs} $out/bin/edumeet-stats-dashboard \
+      --add-flags "$out/lib/edumeet-stats-dashboard/server.js" \
+      --set NODE_ENV production \
+      --set NEXT_TELEMETRY_DISABLED 1
+
+    runHook postInstall
+  '';
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
+
+  meta = {
+    description = "WebRTC call quality diagnostics dashboard for eduMEET";
+    homepage = "https://github.com/edumeet/edumeet-stats-dashboard";
+    license = lib.licenses.asl20;
+    mainProgram = "edumeet-stats-dashboard";
+    platforms = lib.platforms.linux;
+    teams = with lib.teams; [ ngi ];
+  };
+})
