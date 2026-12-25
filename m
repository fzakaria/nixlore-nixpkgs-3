From: "cwel" <cwel67@muse.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pelikan-na-rowerze: init at 0.1.0-unstable-2026-12-25
Date: Fri, 25 Dec 2026 01:14:39 +0000
Message-ID: <607098.patch.135d89f5ca9b@nixpkgs.nixlore.dev>
In-Reply-To: <607098@nixpkgs.nixlore.dev>
References: <607098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607098/commits/135d89f5ca9bebfbec0ed3f5f549fffb5c166588
X-GitHub-Login: cwelik67
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225011439.i9KRNj81vsa9REntEUIXsMS34lpxYzuopHgHWhZilbU@z>

---
 .../by-name/pe/pelikan-na-rowerze/package.nix | 43 +++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/pe/pelikan-na-rowerze/package.nix

diff --git a/pkgs/by-name/pe/pelikan-na-rowerze/package.nix b/pkgs/by-name/pe/pelikan-na-rowerze/package.nix
new file mode 100644
index 000000000000..6229cda2ce2a
--- /dev/null
+++ b/pkgs/by-name/pe/pelikan-na-rowerze/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  sdl3,
+}:
+
+stdenv.mkDerivation {
+  pname = "pelikan-na-rowerze";
+  version = "0.1.0-unstable-2026-12-25";
+
+  src = fetchFromGitHub {
+    owner = "cwelik67";
+    repo = "pelikan-na-rowerze";
+    rev = "f74256ed6dac43d9ff596ecea9f69d8c16f9b932";
+    hash = "sha256-pkiUTRVHx2sMqxchfPdpXuvqvBWJkyDL9QeMqtFtMOQ=";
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
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Hand-written SVG pelican on a bicycle, rendered by an own SDL3 SVG renderer";
+    homepage = "https://github.com/cwelik67/pelikan-na-rowerze";
+    license = lib.licenses.mit;
+    mainProgram = "pelikan-na-rowerze";
+    platforms = lib.platforms.linux;
+  };
+}
