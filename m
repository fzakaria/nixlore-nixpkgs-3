From: "Oliver Schmidt" <os@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] github-runner: fix hard-coded bash in test stubs
Date: Thu, 17 Dec 2026 10:57:47 +0000
Message-ID: <603636.patch.630f85a416ac@nixpkgs.nixlore.dev>
In-Reply-To: <603636@nixpkgs.nixlore.dev>
References: <603636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603636/commits/630f85a416ac9d0ae70c934318298a27307e482f
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (opus 5.5)

for initial discovery, otherwise the tests would have been disabled
---
 pkgs/by-name/gi/github-runner/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/gi/github-runner/package.nix b/pkgs/by-name/gi/github-runner/package.nix
index 7d4cad71f997..8047ccde4cfa 100644
--- a/pkgs/by-name/gi/github-runner/package.nix
+++ b/pkgs/by-name/gi/github-runner/package.nix
@@ -99,6 +99,12 @@ buildDotnetModule (finalAttrs: {
     substituteInPlace src/dir.proj \
       --replace-fail 'git update-index --assume-unchanged ./Runner.Sdk/BuildConstants.cs' \
                      'true'
+
+    # The tests we patch here are only relevant for the self-updater, which is broken anyways
+    # in a read-only nix store and which we disable at the NixOS module level. So feel free to
+    # disable them when patching becomes too complicated; as of now patching is still simple.
+    substituteInPlace src/Test/L0/Listener/UpdateScriptL0.cs \
+      --replace-fail '#!/bin/bash' '#!${runtimeShell}'
   '';
 
   env = {
