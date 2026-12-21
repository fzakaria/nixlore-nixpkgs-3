From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] writers.writeFSharp: create HOME before running dotnet
Date: Mon, 21 Dec 2026 21:27:22 +0000
Message-ID: <605722.patch.ab1431f918a1@nixpkgs.nixlore.dev>
In-Reply-To: <605722@nixpkgs.nixlore.dev>
References: <605722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605722/commits/ab1431f918a132fbc4db26e8a8c27f8fc49759c3
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fsi wrapper points HOME at a directory that does not exist, and
dotnet 10 then aborts with "The user's home directory could not be
determined". This fixes tests.writers.simple.fsharpNoNugetDeps.

Assisted-by: claude-opus-5-5
---
 pkgs/build-support/writers/scripts.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/build-support/writers/scripts.nix b/pkgs/build-support/writers/scripts.nix
index 24673d2bd6ce..45de0c78d8ea 100644
--- a/pkgs/build-support/writers/scripts.nix
+++ b/pkgs/build-support/writers/scripts.nix
@@ -1345,6 +1345,9 @@ rec {
       fsi = writeBash "fsi" ''
         set -euo pipefail
         export HOME=$NIX_BUILD_TOP/.home
+        # dotnet fails with "The user's home directory could not be determined"
+        # when $HOME doesn't exist
+        mkdir -p "$HOME"
         export DOTNET_SKIP_FIRST_TIME_EXPERIENCE=1
         export DOTNET_CLI_TELEMETRY_OPTOUT=1
         export DOTNET_NOLOGO=1
