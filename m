From: "Paul Joubert" <paul@trespaul.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/20] doc: fix skipped numbers in numbered lists
Date: Wed, 16 Dec 2026 21:41:34 +0000
Message-ID: <603420.patch.951872901809@nixpkgs.nixlore.dev>
In-Reply-To: <603420@nixpkgs.nixlore.dev>
References: <603420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603420/commits/9518729018095aabe1eda4d223e04ee8b66b2cd2
X-GitHub-Login: trespaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216214134.PNKP-EblNlgFdmP8JXfUL-atjBq1RdwCZEW95wRoy1Q@z>

---
 nixos/modules/services/web-apps/youtrack.md | 12 ++++++------
 pkgs/README.md                              |  6 +++---
 2 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/web-apps/youtrack.md b/nixos/modules/services/web-apps/youtrack.md
index 91ea0266b29e..8e041d6a1396 100644
--- a/nixos/modules/services/web-apps/youtrack.md
+++ b/nixos/modules/services/web-apps/youtrack.md
@@ -23,11 +23,11 @@ A one-time manual update is required:
 
 1. Before you update take a backup of your YouTrack instance!
 2. Migrate the options you set in `services.youtrack.extraParams` and `services.youtrack.jvmOpts` to `services.youtrack.generalParameters` and `services.youtrack.environmentalParameters` (see the examples and [the YouTrack docs](https://www.jetbrains.com/help/youtrack/server/2023.3/YouTrack-Java-Start-Parameters.html))
-2. To start the upgrade set `services.youtrack.package = pkgs.youtrack`
-3. YouTrack then starts in upgrade mode, meaning you need to obtain the wizard token as above
-4. Select you want to **Upgrade** YouTrack
-5. As source you select `/var/lib/youtrack/2022_3/teamsysdata/` (adopt if you have a different state path)
-6. Change the data directory location to `/var/lib/youtrack/data/`.
-  The other paths should already be right.
+3. To start the upgrade set `services.youtrack.package = pkgs.youtrack`
+4. YouTrack then starts in upgrade mode, meaning you need to obtain the wizard token as above
+5. Select you want to **Upgrade** YouTrack
+6. As source you select `/var/lib/youtrack/2022_3/teamsysdata/` (adopt if you have a different state path)
+7. Change the data directory location to `/var/lib/youtrack/data/`.
+   The other paths should already be right.
 
 If you migrate a larger YouTrack instance, it might be useful to set `-Dexodus.entityStore.refactoring.forceAll=true` in `services.youtrack.generalParameters` for the first startup of YouTrack 2023.x.
diff --git a/pkgs/README.md b/pkgs/README.md
index 28844a6f59a5..53983d2de2ba 100644
--- a/pkgs/README.md
+++ b/pkgs/README.md
@@ -155,7 +155,7 @@ To add a package to Nixpkgs:
 
    - The exact syntax and semantics of the Nix expression language, including the built-in functions, can be found in the [Nix language reference](https://nixos.org/manual/nix/stable/language/).
 
-5. To test whether the package builds, run the following command from the root of the nixpkgs source tree:
+4. To test whether the package builds, run the following command from the root of the nixpkgs source tree:
 
    ```bash
    nix-build -A some-package
@@ -165,13 +165,13 @@ To add a package to Nixpkgs:
    You may want to add the flag `-K` to keep the temporary build directory in case something fails.
    If the build succeeds, a symlink `./result` to the package in the Nix store is created.
 
-6. If you want to install the package into your profile (optional), do
+5. If you want to install the package into your profile (optional), do
 
    ```bash
    nix-env -f . -iA libfoo
    ```
 
-7. Optionally commit the new package and open a pull request [to nixpkgs](https://github.com/NixOS/nixpkgs/pulls), or use [the Patches category](https://discourse.nixos.org/t/about-the-patches-category/477) on Discourse for sending a patch without a GitHub account.
+6. Optionally commit the new package and open a pull request [to nixpkgs](https://github.com/NixOS/nixpkgs/pulls), or use [the Patches category](https://discourse.nixos.org/t/about-the-patches-category/477) on Discourse for sending a patch without a GitHub account.
 
 ## Commit conventions
 
