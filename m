From: "Long Huynh Huu" <long@putputlaw.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] tracy: remove README.md and older tracy versions as suggested in review
Date: Fri, 20 Nov 2026 15:06:56 +0000
Message-ID: <590887.patch.2af51c01bac8@nixpkgs.nixlore.dev>
In-Reply-To: <590887@nixpkgs.nixlore.dev>
References: <590887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590887/commits/2af51c01bac844953a968bc12a928f86db146fdd
X-GitHub-Login: cornservant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261120150656.Lgh4aS856CHT6Hh3xbVy1czRb2aCUMfWBO5BV3MnJ3o@z>

---
 pkgs/by-name/tr/tracy/README.md            | 175 ---------------------
 pkgs/by-name/tr/tracy/package-versions.nix |  21 ---
 pkgs/by-name/tr/tracy/package.nix          |   2 -
 pkgs/by-name/tr/tracy/tracy-0.11.nix       |  17 --
 pkgs/by-name/tr/tracy/tracy-0.12.nix       |  44 ------
 pkgs/top-level/aliases.nix                 |   2 +
 pkgs/top-level/all-packages.nix            |   2 -
 7 files changed, 2 insertions(+), 261 deletions(-)
 delete mode 100644 pkgs/by-name/tr/tracy/README.md
 delete mode 100644 pkgs/by-name/tr/tracy/tracy-0.11.nix
 delete mode 100644 pkgs/by-name/tr/tracy/tracy-0.12.nix

diff --git a/pkgs/by-name/tr/tracy/README.md b/pkgs/by-name/tr/tracy/README.md
deleted file mode 100644
index e70914dd3da1..000000000000
--- a/pkgs/by-name/tr/tracy/README.md
+++ /dev/null
@@ -1,175 +0,0 @@
-# Tracy Profiler
-
-Upstream: [wolfpld/tracy](https://github.com/wolfpld/tracy)
-
-The Tracy profiler guarantees neither forward nor backward compatibility of its
-tracing protocol between releases of the Tracy UI, requiring the UI version to match
-the SDK version of the compiled target. Providing a single version of Tracy suffices
-for in-tree packages, however developers working on out-of-tree projects need a Tracy
-compatible with their build.
-
-To support both scenarios, this provides several versions of Tracy (`tracy_x_xx`)
-with the most recent available "by name" as `tracy`.
-
-## Version Retention Guidelines
-
-Older releases of Tracy are provided as a convenience, not a guarantee. Maintainers
-should balance relevance to nixpkgs, maintenance burden, and user need.
-
-- Dependants in nixpkgs use `tracy` rather than a pinned version;
-- No more than three pinned versions of Tracy are maintained, assuming annual release
-  cadence of upstream;
-- Older versions which block or inconvenience an upgrade to nixpkgs as a whole will be
-  dropped;
-- Exceptions or changes to guidelines are documented here.
-
-As with all packages, maintainers should use their best judgement on what to drop and
-what to retain.
-
-## Tracy Dependencies
-
-Tracy uses [CPM.cmake](https://github.com/cpm-cmake/CPM.cmake) to manage its dependencies.
-CPM normally downloads dependencies during cmake configure, but that is incompatible with a
-nixpkg build. This package uses several [Devendoring Strategies](#devendoring-strategies)
-to provide dependencies to upstream's cmake build environment.
-
-| Strategy                      | When to Use                                          |
-|-------------------------------|------------------------------------------------------|
-| nixpkgs                       | CPM NAME matches cmake package name                  |
-| nixpkgs FindPackage           | CPM NAME or target name differs from nixpkgs         |
-| nixpkgs src                   | Need different build options than nixpkgs default    |
-| vendored                      | Package not in nixpkgs or incompatible               |
-
-### Tracy 0.11.x
-
-| Dependency        | Tracy Ver | nixpkgs Ver | Strategy        | Notes                     |
-|-------------------|-----------|-------------|-----------------|---------------------------|
-| capstone          | 5.0.1     | 5.0.6       | nixpkgs         |                           |
-| glfw              | 3.3.8     | 3.4         | nixpkgs         |                           |
-| wayland-protocols | 1.32      | 1.46        | nixpkgs         | XML protocol files only   |
-
-### Tracy 0.12.x
-
-| Dependency           | Tracy Ver        | nixpkgs Ver | Strategy            | Notes                          |
-|----------------------|------------------|-------------|---------------------|--------------------------------|
-| capstone             | 6.0.0-Alpha1     | 5.0.6       | vendored            | Needs v6 alpha                 |
-| ImGui                | 1.91.9b-docking  | 1.91.4      | vendored            | Needs docking branch           |
-| nfd                  | 1.2.1            | 1.2.1       | nixpkgs src         | ABI mismatch (NFD_PORTAL)      |
-| PackageProject.cmake | 1.11.1           | -           | vendored            | Transitive dep of PPQSort      |
-| PPQSort              | 1.0.5            | -           | vendored            | Not in nixpkgs                 |
-| zstd                 | 1.5.6            | 1.5.7       | nixpkgs FindPackage | `Findzstd.cmake` alias         |
-| wayland-protocols    | 1.37             | 1.46        | nixpkgs             | XML protocol files only        |
-
-### Tracy 0.13.x
-
-| Dependency           | Tracy Ver        | nixpkgs Ver | Strategy              | Notes                          |
-|----------------------|------------------|-------------|-----------------------|--------------------------------|
-| base64               | 0.5.2            | -           | vendored              | Not in nixpkgs                 |
-| capstone             | 6.0.0-Alpha5     | 5.0.6       | vendored              | Needs v6 alpha                 |
-| curl                 | 8.17.0           | 8.17.0      | nixpkgs               |                                |
-| ImGui                | 1.92.5-docking   | 1.91.4      | vendored              | Needs docking branch           |
-| html-tidy            | 5.8.0            | 5.8.0       | nixpkgs FindPackage   | `Findtidy.cmake` shim          |
-| md4c                 | 0.5.2            | 0.5.2       | nixpkgs               |                                |
-| nfd                  | 1.2.1            | 1.2.1       | nixpkgs src           | ABI mismatch (NFD_PORTAL)      |
-| nlohmann_json        | 3.12.0           | 3.12.0      | nixpkgs FindPackage   | `Findjson.cmake` shim          |
-| PackageProject.cmake | 1.11.1           | -           | vendored              | Transitive dep of PPQSort      |
-| PPQSort              | 1.0.6            | -           | vendored              | Not in nixpkgs                 |
-| pugixml              | 1.15             | 1.15        | nixpkgs               |                                |
-| usearch              | 2.21.3           | -           | vendored              | Not in nixpkgs                 |
-| wayland-protocols    | 1.37             | 1.46        | nixpkgs               | XML protocol files only        |
-| zstd                 | 1.5.6            | 1.5.7       | nixpkgs FindPackage   | `Findzstd.cmake` alias         |
-
-### Tracy 0.14.x
-
-| Dependency           | Tracy Ver       | nixpkgs Ver | Strategy            | Notes                                   |
-|----------------------|-----------------|-------------|---------------------|-----------------------------------------|
-| base64               | 0.5.2           | -           | vendored            | Not in nixpkgs                          |
-| capstone             | 6.0.0-Alpha5    | 5.0.9       | vendored            | Needs v6 alpha                          |
-| curl                 | 8.21.0          | 8.23.0      | nixpkgs             |                                         |
-| ImGui                | 1.92.9b-docking | 1.91.4      | vendored            | Needs docking branch                    |
-| html-tidy            | 5.8.0           | 5.8.0       | nixpkgs FindPackage | `Findtidy.cmake` shim                   |
-| md4c                 | 65c6c9d         | 0.5.3       | vendored            | Needs footnote reference support        |
-| nfd                  | 3cd252a patched | 1.3.0       | vendored            | Tracy applies patch                     |
-| nlohmann_json        | 3.12.0          | 3.12.0      | nixpkgs FindPackage | `Findjson.cmake` shim                   |
-| PackageProject.cmake | 1.11.1          | -           | vendored            | Transitive dep of PPQSort               |
-| PPQSort              | 1.0.6           | -           | vendored            | Not in nixpkgs                          |
-| pugixml              | 1.16            | 1.16        | nixpkgs             |                                         |
-| usearch              | 2.26.0          | 2.26.0      | vendored            | Nixpkgs version doesn't provide headers |
-| zstd                 | 1.5.7           | 1.5.7       | nixpkgs FindPackage | `Findusearch.cmake` alias               |
-
-### Tracy 0.15.x
-
-| Dependency           | Tracy Ver      | nixpkgs Ver | Strategy            | Notes                                   |
-|----------------------|----------------|-------------|---------------------|-----------------------------------------|
-| base64               | 0.5.2          | -           | vendored            | Not in nixpkgs                          |
-| capstone             | 6.0.0-Alpha11  | 5.0.9       | vendored            | Needs v6 alpha                          |
-| curl                 | 8.23.0         | 8.23.0      | nixpkgs             |                                         |
-| ImGui                | 1.93.0-docking | 1.91.4      | vendored            | Needs docking branch                    |
-| html-tidy            | 5.8.0          | 5.8.0       | nixpkgs FindPackage | `Findtidy.cmake` shim                   |
-| md4c                 | 60e8065        | 0.5.3       | vendored            | Needs footnote reference support        |
-| nfd                  | 1.4.1 patched  | 1.3.0       | vendored            |                                         |
-| nlohmann_json        | 3.12.0         | 3.12.0      | nixpkgs FindPackage | `Findjson.cmake` shim                   |
-| PackageProject.cmake | 1.11.1         | -           | vendored            | Transitive dep of PPQSort               |
-| PPQSort              | 1.0.6 patched  | -           | vendored            | Not in nixpkgs                          |
-| pugixml              | 1.16           | 1.16        | nixpkgs             |                                         |
-| usearch              | 2.26.4         | 2.26.0      | vendored            | Nixpkgs version doesn't provide headers |
-| pandoc               | 3.12.1         | 3.7.0.2     | nixpkgs             |                                         |
-| python3              | -              | 3.14.10     | nixpkgs             |                                         |
-| zstd                 | 1.5.7          | 1.5.7       | nixpkgs FindPackage | `Findusearch.cmake` alias               |
-
-## Devendoring Strategies
-
-## Strategy: nixpkgs
-
-The CPM `NAME` matches the cmake package name and the package provides cmake config or pkg-config.
-
-### Mechanism
-
-With `CPM_LOCAL_PACKAGES_ONLY=TRUE`, CPM calls `find_package()` before attempting download. If the
-nixpkgs package is found, CPM uses it.
-
-### Implementation
-
-Add the nixpkgs dependency to `extrabuildInputs`.
-
-## Strategy: nixpkgs FindPackage
-
-A compatible nixpkgs package exists but either:
-- CPM uses a different `NAME` than the cmake package name
-- cmake target names differ from what tracy expects
-
-### Mechanism
-
-Find modules in `CMAKE_MODULE_PATH` are tried before config files. When `find_package(foo)` is called, cmake finds our `Findfoo.cmake` which can delegate to the real package and create any necessary aliases.
-
-### Implementation
-
-- Add the nixpkgs dependency to `extrabuildInputs`.
-- Create a `Find<dep>.cmake` module in the `cmake` directory and adjust package and target names.
-
-## Strategy: nixpkgs src
-
-Package exists in nixpkgs with compatible source but upstream needs different build options.
-
-### Mechanism
-
-With a `CPM_<dep>_SOURCE` cmake option set, CPM finds the dependency sources in the provided directory.
-
-### Implementation
-
-Add the nixpkgs package `.src` attribute to the `cpmSrcs` list with a `name` attribute matching the
-CPM `NAME`.
-
-## Strategy: Vendored Source
-
-Package is not available in nixpkgs or is incompatible.
-
-### Mechanism
-
-Uses the same mechanism as a nixpkg src, except the source is downloaded with a fetcher such as
-`fetchFromGithub`.
-
-### Implementation
-
-Add an appropriate fetcher to the `cpmSrcs` list, ensuring that the name matches what CPM expects (case-sensitive).
-
diff --git a/pkgs/by-name/tr/tracy/package-versions.nix b/pkgs/by-name/tr/tracy/package-versions.nix
index 7c86d5b4a02a..a2c0e28b1826 100644
--- a/pkgs/by-name/tr/tracy/package-versions.nix
+++ b/pkgs/by-name/tr/tracy/package-versions.nix
@@ -10,7 +10,6 @@
   pkg-config,
   wayland-scanner,
 
-  capstone,
   dbus,
   freetype,
   glfw,
@@ -200,26 +199,6 @@ let
     };
 in
 rec {
-  tracy_0_11 = mkTracyPackage (
-    import ./tracy-0.11.nix {
-      inherit
-        lib
-        stdenv
-        capstone
-        ;
-    }
-  );
-
-  tracy_0_12 = mkTracyPackage (
-    import ./tracy-0.12.nix {
-      inherit
-        fetchFromGitHub
-        zstd
-        nativefiledialog-extended
-        ;
-    }
-  );
-
   tracy_0_13 = mkTracyPackage (
     import ./tracy-0.13.nix {
       inherit
diff --git a/pkgs/by-name/tr/tracy/package.nix b/pkgs/by-name/tr/tracy/package.nix
index 0a5280a33a8c..b4cdf9da1694 100644
--- a/pkgs/by-name/tr/tracy/package.nix
+++ b/pkgs/by-name/tr/tracy/package.nix
@@ -10,7 +10,6 @@
   pkg-config,
   wayland-scanner,
 
-  capstone,
   dbus,
   freetype,
   glfw,
@@ -50,7 +49,6 @@
     pkg-config
     wayland-scanner
 
-    capstone
     dbus
     freetype
     glfw
diff --git a/pkgs/by-name/tr/tracy/tracy-0.11.nix b/pkgs/by-name/tr/tracy/tracy-0.11.nix
deleted file mode 100644
index 66af63dee7bb..000000000000
--- a/pkgs/by-name/tr/tracy/tracy-0.11.nix
+++ /dev/null
@@ -1,17 +0,0 @@
-{
-  lib,
-  stdenv,
-
-  capstone,
-}:
-
-{
-  version = "0.11.1";
-  srcHash = "sha256-HofqYJT1srDJ6Y1f18h7xtAbI/Gvvz0t9f0wBNnOZK8=";
-  patches = lib.optional (
-    stdenv.hostPlatform.isDarwin && lib.versionOlder stdenv.hostPlatform.darwinMinVersion "11"
-  ) ./dont-use-the-uniformtypeidentifiers-framework.patch;
-  extraBuildInputs = [
-    capstone
-  ];
-}
diff --git a/pkgs/by-name/tr/tracy/tracy-0.12.nix b/pkgs/by-name/tr/tracy/tracy-0.12.nix
deleted file mode 100644
index 8d70fd97a330..000000000000
--- a/pkgs/by-name/tr/tracy/tracy-0.12.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  fetchFromGitHub,
-
-  zstd,
-  nativefiledialog-extended,
-}:
-{
-  version = "0.12.2";
-  srcHash = "sha256-voHql8ETnrUMef14LYduKI+0LpdnCFsvpt8B6M/ZNmc=";
-  extraBuildInputs = [ zstd ];
-  cpmSrcs = [
-    (fetchFromGitHub {
-      name = "ImGui";
-      owner = "ocornut";
-      repo = "imgui";
-      rev = "v1.91.9b-docking";
-      hash = "sha256-mQOJ6jCN+7VopgZ61yzaCnt4R1QLrW7+47xxMhFRHLQ=";
-    })
-    # Use nixpkgs source but let CPM build with tracy's options (NFD_PORTAL)
-    (nativefiledialog-extended.src // { name = "nfd"; })
-    (fetchFromGitHub {
-      name = "PPQSort";
-      owner = "GabTux";
-      repo = "PPQSort";
-      rev = "v1.0.5";
-      hash = "sha256-EMZVI/uyzwX5637/rdZuMZoql5FTrsx0ESJMdLVDmfk=";
-    })
-    # Transitive from PPQSort
-    (fetchFromGitHub {
-      name = "PackageProject.cmake";
-      owner = "TheLartians";
-      repo = "PackageProject.cmake";
-      rev = "v1.11.1";
-      hash = "sha256-E7WZSYDlss5bidbiWL1uX41Oh6JxBRtfhYsFU19kzIw=";
-    })
-    (fetchFromGitHub {
-      name = "capstone";
-      owner = "capstone-engine";
-      repo = "capstone";
-      rev = "6.0.0-Alpha1";
-      hash = "sha256-oKRu3P1inWueEMIpL0uI2ayCMHZ9FIVotil4sqwLqH4=";
-    })
-  ];
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 4cddd0a60cda..2def62d4c6a9 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2910,6 +2910,8 @@ mapAliases {
   tpm-luks = throw "'tpm-luks' has been removed due to a lack of maintenance"; # Added 2026-07-27
   tracker = throw "'tracker' has been renamed to/replaced by 'tinysparql'"; # Converted to throw 2025-10-27
   tracker-miners = throw "'tracker-miners' has been renamed to/replaced by 'localsearch'"; # Converted to throw 2025-10-27
+  tracy_0_11 = throw "'tracy_0_11' has been removed in favor of newer versions"; # Added 2026-12-01
+  tracy_0_12 = throw "'tracy_0_12' has been removed in favor of newer versions"; # Added 2026-12-01
   transfig = throw "'transfig' has been renamed to/replaced by 'fig2dev'"; # Converted to throw 2025-10-27
   transifex-client = throw "'transifex-client' has been renamed to/replaced by 'transifex-cli'"; # Converted to throw 2025-10-27
   transmission = throw "transmission_3 has been removed in favour of transmission_4. Note that upgrade caused data loss for some users so backup is recommended (see NixOS 24.11 release notes for details)"; # Converted to throw 2025-10-26
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b1d81a15dc94..4e1b9bfe8413 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1767,8 +1767,6 @@ with pkgs;
   tsm-client-withGui = callPackage ../by-name/ts/tsm-client/package.nix { enableGui = true; };
 
   inherit (callPackages ../by-name/tr/tracy/package-versions.nix { })
-    tracy_0_11
-    tracy_0_12
     tracy_0_13
     tracy_0_14
     tracy_0_15
