From: "William Brockhus" <pickeringw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/18] octoprint.plugins: add nix-update support via passthru.updateScript
Date: Tue, 15 Sep 2026 07:05:08 +0000
Message-ID: <563470.patch.e5f9c1a2d381@nixpkgs.nixlore.dev>
In-Reply-To: <563470@nixpkgs.nixlore.dev>
References: <563470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563470/commits/e5f9c1a2d381a4ba517dae842f067afbfa1c7c16
X-GitHub-Login: YodaDaCoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Every plugin in this file is a plain fetchFromGitHub/fetchFromGitLab
buildPythonPackage with a version pinned to a tag, so nix-update can
already handle them mechanically. None of them declared an
updateScript, so bumps had to be done by hand. Add
passthru.updateScript = nix-update-script { } once in the shared
buildPlugin helper so it applies to every plugin uniformly.

These plugins aren't reachable as top-level pkgs.<name> attrs (they
only exist inside octoprint's own private python package set, via
octoprint.tests.plugins.<name>), so this doesn't make them eligible
for automated bot updates (r-ryantm/nixpkgs-update source their
candidates from Repology, which only sees the top-level package
listing) — it only enables `nix-update octoprint.tests.plugins.<name>`
for manual/scripted use.

Assisted-by: Claude Code (claude-sonnet-5)
---
 pkgs/by-name/oc/octoprint/plugins.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/oc/octoprint/plugins.nix b/pkgs/by-name/oc/octoprint/plugins.nix
index df07ed716caa..919cece649e9 100644
--- a/pkgs/by-name/oc/octoprint/plugins.nix
+++ b/pkgs/by-name/oc/octoprint/plugins.nix
@@ -5,6 +5,7 @@
   fetchFromGitLab,
   fetchpatch,
   marlin-calc,
+  nix-update-script,
 }:
 
 self: super:
@@ -19,6 +20,9 @@ let
         propagatedBuildInputs = (args.propagatedBuildInputs or [ ]) ++ [ super.octoprint ];
         # none of the following have tests
         doCheck = false;
+        passthru = (args.passthru or { }) // {
+          updateScript = nix-update-script { };
+        };
       }
     );
 in
