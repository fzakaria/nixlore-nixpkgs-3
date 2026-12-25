From: "cwel" <cwel67@muse.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pelikan-na-rowerze: init at 0.1.0
Date: Fri, 25 Dec 2026 01:14:39 +0000
Message-ID: <607098.patch.05a0a1d5237a@nixpkgs.nixlore.dev>
In-Reply-To: <607098@nixpkgs.nixlore.dev>
References: <607098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607098/commits/05a0a1d5237afa7228dc06bb86be5309b5bbd759
X-GitHub-Login: cwelik67
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also add cwelik67 to the maintainer list.
---
 maintainers/maintainer-list.nix               |  6 +++
 .../by-name/pe/pelikan-na-rowerze/package.nix | 47 +++++++++++++++++++
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/pe/pelikan-na-rowerze/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 2b190122c8cc..60fd7b0ee442 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -6388,6 +6388,12 @@
     github = "cvengler";
     githubId = 12272949;
   };
+  cwelik67 = {
+    email = "cwel67@muse.ai";
+    github = "cwelik67";
+    githubId = 373343801;
+    name = "cwel";
+  };
   cwoac = {
     email = "oliver@codersoffortune.net";
     github = "cwoac";
diff --git a/pkgs/by-name/pe/pelikan-na-rowerze/package.nix b/pkgs/by-name/pe/pelikan-na-rowerze/package.nix
new file mode 100644
index 000000000000..8f65a1c3a423
--- /dev/null
+++ b/pkgs/by-name/pe/pelikan-na-rowerze/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  sdl3,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "pelikan-na-rowerze";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "cwelik67";
+    repo = "pelikan-na-rowerze";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-CWgBDwtnFoXg0t+cRvVP5IUcXcF8AQUObT3lEKdZ/zM=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ sdl3 ];
+
+  buildPhase = ''
+    runHook preBuild
+    cc -O2 -Wall -Wextra -o pelikan-na-rowerze src/main.c $(pkg-config --cflags --libs sdl3) -lm
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 pelikan-na-rowerze $out/bin/pelikan-na-rowerze
+    install -Dm644 assets/pelikan.svg $out/share/pelikan-na-rowerze/pelikan.svg
+    install -Dm644 assets/pelikan.svg $out/share/icons/hicolor/scalable/apps/pelikan-na-rowerze.svg
+    install -Dm644 pelikan-na-rowerze.desktop $out/share/applications/pelikan-na-rowerze.desktop
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Hand-written SVG pelican on a bicycle, rendered by an own SDL3 SVG renderer";
+    homepage = "https://github.com/cwelik67/pelikan-na-rowerze";
+    changelog = "https://github.com/cwelik67/pelikan-na-rowerze/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    mainProgram = "pelikan-na-rowerze";
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ cwelik67 ];
+  };
+})
