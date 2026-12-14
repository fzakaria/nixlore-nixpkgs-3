From: "Christoph Otter" <chipshort@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] musescore: enable MUSE_MODULE_NETWORK_WEBSOCKET
Date: Mon, 14 Dec 2026 10:00:49 +0000
Message-ID: <602260.patch.70d77b214242@nixpkgs.nixlore.dev>
In-Reply-To: <602260@nixpkgs.nixlore.dev>
References: <602260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602260/commits/70d77b214242b46eb744877bb58a003fd41e0420
X-GitHub-Login: chipshort
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream only builds the plugin WebSocket API (`MuseApi.Websocket`) when
`MUSE_MODULE_NETWORK_WEBSOCKET` is set: `CMakeLists.txt` defaults
`QT_ADD_WEBSOCKET` to OFF, and `SetupConfigure.cmake` turns it on only
under that define, which also adds the `Qt::WebSockets` dependency.

Their release CI sets `MUSESCORE_BUILD_WEBSOCKET=ON` for the binaries
they publish, but nixpkgs calls `cmake` directly, so the module was off.
Plugins that talk to external tools over WebSocket then fail at runtime
with `not registered creator for api: MuseApi.Websocket`; for example
the mcp-musescore bridge never connects.

This is independent of the MuseScore version: 4.7.8 and current `main`
still default it to off, so a version bump alone would not fix it.

Add `qt6.qtwebsockets` for the new link dependency.

Assisted-by: OpenCode (DeepSeek V4.1 Flash)
---
 pkgs/by-name/mu/musescore/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/mu/musescore/package.nix b/pkgs/by-name/mu/musescore/package.nix
index 54d4d065c1b0..268460a9fe7c 100644
--- a/pkgs/by-name/mu/musescore/package.nix
+++ b/pkgs/by-name/mu/musescore/package.nix
@@ -69,6 +69,11 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "MUSE_MODULE_DIAGNOSTICS_CRASHPAD_CLIENT" false)
     # Don't build unit tests unless we are going to run them.
     (lib.cmakeBool "MUSE_ENABLE_UNIT_TESTS" finalAttrs.finalPackage.doCheck)
+    # Also enables QT_ADD_WEBSOCKET in SetupConfigure.cmake. Upstream's release
+    # CI sets this for their binaries, and MuseScore only builds the plugin
+    # WebSocket API (`MuseApi.Websocket`) with it; plugins that talk to external
+    # tools over WebSocket need that API.
+    (lib.cmakeBool "MUSE_MODULE_NETWORK_WEBSOCKET" true)
     # Upstream defaults this to OFF outside their CI builds
     (lib.cmakeBool "MUSE_MODULE_AUDIO_PIPEWIRE" stdenv.hostPlatform.isLinux)
   ]
@@ -132,6 +137,7 @@ stdenv.mkDerivation (finalAttrs: {
     qt6.qtnetworkauth
     qt6.qtscxml
     qt6.qtsvg
+    qt6.qtwebsockets
     lame
     libogg
     libopus
