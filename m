From: "Linyu Yang" <40310265+Godalin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmuxPlugins.tmux-which-key: fix XDG initialization on Darwin
Date: Wed, 23 Dec 2026 13:59:16 +0000
Message-ID: <606416.patch.edca5ab0d22c@nixpkgs.nixlore.dev>
In-Reply-To: <606416@nixpkgs.nixlore.dev>
References: <606416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606416/commits/edca5ab0d22c063dd5a8d0a8dccd41ad90f1d54d
X-GitHub-Login: Godalin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/misc/tmux-plugins/tmux-which-key/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/tmux-plugins/tmux-which-key/default.nix b/pkgs/misc/tmux-plugins/tmux-which-key/default.nix
index a86ffb6a0308..7ffb99be0bb9 100644
--- a/pkgs/misc/tmux-plugins/tmux-which-key/default.nix
+++ b/pkgs/misc/tmux-plugins/tmux-which-key/default.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   lib,
   check-jsonschema,
+  coreutils,
   python3,
 }:
 mkTmuxPlugin {
@@ -15,8 +16,10 @@ mkTmuxPlugin {
   ];
 
   postPatch = ''
-    substituteInPlace plugin.sh.tmux --replace-fail \
-      python3 "${lib.getExe (python3.withPackages (ps: with ps; [ pyyaml ]))}"
+    substituteInPlace plugin.sh.tmux \
+      --replace-fail 'realpath ' '${lib.getExe' coreutils "realpath"} ' \
+      --replace-fail 'readlink ' '${lib.getExe' coreutils "readlink"} ' \
+      --replace-fail python3 "${lib.getExe (python3.withPackages (ps: with ps; [ pyyaml ]))}"
   '';
 
   preInstall = ''
