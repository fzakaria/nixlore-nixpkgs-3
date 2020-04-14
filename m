From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] teams/maintainers list: show instructions for validating the contents
Date: Tue, 14 Apr 2020 19:48:40 +0000
Message-ID: <85247.patch.2f446d84cdd0@nixpkgs.nixlore.dev>
In-Reply-To: <85247@nixpkgs.nixlore.dev>
References: <85247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85247/commits/2f446d84cdd06522d2fc2e01ec520a143b09786f
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/maintainers.nix       | 4 ++--
 maintainers/maintainer-list.nix | 6 +++++-
 maintainers/team-list.nix       | 5 ++++-
 3 files changed, 11 insertions(+), 4 deletions(-)

diff --git a/lib/tests/maintainers.nix b/lib/tests/maintainers.nix
index d9d21ea74fbe..935d256d218d 100644
--- a/lib/tests/maintainers.nix
+++ b/lib/tests/maintainers.nix
@@ -1,8 +1,8 @@
 # to run these tests (and the others)
 # nix-build nixpkgs/lib/tests/release.nix
 { # The pkgs used for dependencies for the testing itself
-  pkgs
-, lib
+  pkgs ? import ../.. {}
+, lib ? pkgs.lib
 }:
 
 let
diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 5e8a93473213..689503eb7a55 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -45,7 +45,11 @@
 
     More fields may be added in the future, however, in order to comply with GDPR this file should stay as minimal as possible.
 
-    Please keep the list alphabetically sorted.
+    When editing this file:
+     * keep the list alphabetically sorted
+     * test the validity of the format with:
+         nix-build lib/tests/maintainers.nix
+
     See `./scripts/check-maintainer-github-handles.sh` for an example on how to work with this data.
 */
 {
diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 2ea345a652d2..1b96dce645ef 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -19,7 +19,10 @@
 
   More fields may be added in the future.
 
-  Please keep the list alphabetically sorted.
+  When editing this file:
+   * keep the list alphabetically sorted
+   * test the validity of the format with:
+       nix-build lib/tests/teams.nix
   */
 
 { lib }:
