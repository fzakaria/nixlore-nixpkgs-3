From: "Christoph Otter" <chipshort@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] musescore: enable MUSE_MODULE_NETWORK_WEBSOCKET
Date: Mon, 14 Dec 2026 10:00:49 +0000
Message-ID: <602260.patch.2691731dae94@nixpkgs.nixlore.dev>
In-Reply-To: <602260@nixpkgs.nixlore.dev>
References: <602260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602260/commits/2691731dae948dd596416bc4409aeb3214f36557
X-GitHub-Login: chipshort
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream's release builds enable the plugin WebSocket API, but nixpkgs
did not, so plugins that use it fail at runtime. Enable the module and
add the Qt dependency it links against.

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
