From: "vitalikr2x3" <vitalikr2x3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lyrics-term: init at 4.0.0
Date: Tue, 29 Dec 2026 11:27:01 +0000
Message-ID: <608886.patch.8917f9d8d31b@nixpkgs.nixlore.dev>
In-Reply-To: <608886@nixpkgs.nixlore.dev>
References: <608886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608886/commits/8917f9d8d31bb0d7d8912b1e72b4df0cfcf78217
X-GitHub-Login: vitalikr2x3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229112701._BZIS4BKow_4QdONHco9uh5dNqis0u-XkP7-X5CAkHA@z>

---
 pkgs/by-name/ly/lyrics-term/package.nix | 52 +++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/ly/lyrics-term/package.nix

diff --git a/pkgs/by-name/ly/lyrics-term/package.nix b/pkgs/by-name/ly/lyrics-term/package.nix
new file mode 100644
index 000000000000..6858674c9578
--- /dev/null
+++ b/pkgs/by-name/ly/lyrics-term/package.nix
@@ -0,0 +1,52 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, meson
+, ninja
+, pkg-config
+, curl
+, freetype
+, dbus
+, nlohmann_json
+}:
+
+let
+  # ckdl is fetched as a source and copied into subprojects/ (the build has no network access)
+  ckdl = fetchFromGitHub {
+    owner = "tjol";
+    repo = "ckdl";
+    rev = "c9c33fe64446287215e80705545139d92a48f829";
+    hash = "sha256-B1M6QBgsmV80ltyyoW4TrWRyo/dkx+U5hee2Ynn6spg=";
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "lyrics-term";
+  version = "4.0.0";
+
+  src = fetchFromGitHub {
+    owner = "vitalikr2x3";
+    repo = "lyrics-term";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-x7Kai8IEy76B1KLBzfNBlALkqonynrQLLIRBUvf9UN8=";
+  };
+
+  postPatch = ''
+    mkdir -p subprojects
+    cp -r --no-preserve=mode ${ckdl} subprojects/ckdl
+    cp subprojects/packagefiles/ckdl/meson.build subprojects/ckdl/meson.build
+  '';
+
+  nativeBuildInputs = [ meson ninja pkg-config ];
+  buildInputs = [ curl freetype dbus nlohmann_json ];
+
+  mesonFlags = [ "-Dspicy=false" ];
+
+  meta = {
+    description = "Terminal synced lyrics for MPRIS players and the Windows media session";
+    homepage = "https://github.com/vitalikr2x3/lyrics-term";
+    changelog = "https://github.com/vitalikr2x3/lyrics-term/blob/main/CHANGELOG.md";
+    license = lib.licenses.mit;
+    mainProgram = "lyrics-term";
+    platforms = lib.platforms.linux;
+  };
+})
