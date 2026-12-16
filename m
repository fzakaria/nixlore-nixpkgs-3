From: "Carl" <github@lillecarl.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.libtmux: disable racy timeout tests on darwin
Date: Wed, 16 Dec 2026 12:39:56 +0000
Message-ID: <603184.patch.b27397955c67@nixpkgs.nixlore.dev>
In-Reply-To: <603184@nixpkgs.nixlore.dev>
References: <603184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603184/commits/b27397955c67751bb175584440a5146a765ca8f9
X-GitHub-Login: Lillecarl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216123956.y97qD7FZY5pReNeHb_22t-akRZms-xkGo4sp7eDofgc@z>

Assisted-by: Claude Code (Claude Opus 5.6)
---
 pkgs/development/python-modules/libtmux/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/libtmux/default.nix b/pkgs/development/python-modules/libtmux/default.nix
index a54a3cbff3ea..f0cef6903aad 100644
--- a/pkgs/development/python-modules/libtmux/default.nix
+++ b/pkgs/development/python-modules/libtmux/default.nix
@@ -68,6 +68,11 @@ buildPythonPackage (finalAttrs: {
     "test_server_sessions_missing_socket_returns_empty"
     # /tmp resolves to /private/tmp
     "test_unusable_tmux_tmpdir_falls_back_to_tmp"
+    # assert 0 == 1: the first run of a new script can exceed the 0.2 s timeout
+    # on Darwin, so the fake tmux is killed before it writes its PID file
+    "test_tmux_cmd_timeout_kills_and_reaps_hanging_binary"
+    "test_wedged_server_raises_command_timeout_instead_of_empty[raise_if_dead]"
+    "test_wedged_server_is_alive_returns_false_quietly"
   ];
 
   pythonImportsCheck = [ "libtmux" ];
