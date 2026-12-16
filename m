From: "Carl" <github@lillecarl.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.libtmux: disable tests failing on darwin
Date: Wed, 16 Dec 2026 12:39:55 +0000
Message-ID: <603184.patch.a41648f9c0e9@nixpkgs.nixlore.dev>
In-Reply-To: <603184@nixpkgs.nixlore.dev>
References: <603184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603184/commits/a41648f9c0e9be27556c1f64d2ba8d4b9396dde3
X-GitHub-Login: Lillecarl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216123955.QgXG8Z8y-4Qgyl8x_cb4xb9ikLGJYWWFOXaF1P2uRg0@z>

Three tests create sockets under the build directory, and the path
exceeds the 103-byte limit for unix sockets on Darwin. One expects
/tmp and gets /private/tmp.
---
 pkgs/development/python-modules/libtmux/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/libtmux/default.nix b/pkgs/development/python-modules/libtmux/default.nix
index c25eeb670aef..a54a3cbff3ea 100644
--- a/pkgs/development/python-modules/libtmux/default.nix
+++ b/pkgs/development/python-modules/libtmux/default.nix
@@ -61,6 +61,13 @@ buildPythonPackage (finalAttrs: {
     "test_capture_pane_end"
     # IndexError: list index out of range
     "test_new_window_with_environment"
+    # libtmux.exc.SocketPathTooLong: the socket under the build directory
+    # exceeds the 103-byte limit for unix socket paths on Darwin
+    "test_long_symlinked_tmpdir_is_measured_after_resolving"
+    "test_server_context_manager_spares_the_default_socket"
+    "test_server_sessions_missing_socket_returns_empty"
+    # /tmp resolves to /private/tmp
+    "test_unusable_tmux_tmpdir_falls_back_to_tmp"
   ];
 
   pythonImportsCheck = [ "libtmux" ];
