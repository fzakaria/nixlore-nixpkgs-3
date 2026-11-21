From: "Gus" <58223632+thegu5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] shira: drop
Date: Sat, 21 Nov 2026 12:31:30 +0000
Message-ID: <591265.patch.3f9a2d5b61d5@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/3f9a2d5b61d5ba82046b410946b30fd4269f59ce
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shira/package.nix | 58 -------------------------------
 pkgs/top-level/aliases.nix        |  1 +
 2 files changed, 1 insertion(+), 58 deletions(-)
 delete mode 100644 pkgs/by-name/sh/shira/package.nix

diff --git a/pkgs/by-name/sh/shira/package.nix b/pkgs/by-name/sh/shira/package.nix
deleted file mode 100644
index de8c769183f9..000000000000
--- a/pkgs/by-name/sh/shira/package.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{
-  lib,
-  python3Packages,
-  fetchFromGitHub,
-  ffmpeg,
-}:
-
-python3Packages.buildPythonApplication (finalAttrs: {
-  pname = "shira";
-  version = "1.8.5";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "KraXen72";
-    repo = "shira";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-SPR2Jtc6mYURwMl4c/v2fPGydBu7aOhrvetgFoBvjoM=";
-  };
-
-  build-system = [
-    python3Packages.hatchling
-  ];
-
-  dependencies = with python3Packages; [
-    click
-    mediafile
-    pillow
-    python-dateutil
-    requests-cache
-    yt-dlp
-    ytmusicapi
-  ];
-
-  # Needed because of:
-  # ytmusicapi==1.12.1 not satisfied by version 1.12.2
-  # yt-dlp==2026.3.17 not satisfied by version 2026.7.4
-  pythonRelaxDeps = [
-    "ytmusicapi"
-    "yt-dlp"
-  ];
-
-  makeWrapperArgs = [
-    "--prefix"
-    "PATH"
-    ":"
-    "${lib.makeBinPath [
-      ffmpeg
-    ]}"
-  ];
-
-  meta = {
-    description = "Download music from YouTube, YouTube Music and Soundcloud";
-    homepage = "https://github.com/KraXen72/shira/";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ thegu5 ];
-    mainProgram = "shiradl";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 7ebf30ecbf32..4e965908478a 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2630,6 +2630,7 @@ mapAliases {
   shared_desktop_ontologies = throw "'shared_desktop_ontologies' has been removed as it had been abandoned upstream"; # Added 2025-11-09
   sharkey = throw "'sharkey' has been dropped as it has not been updated in a sufficiently timely manner considering its attack surface"; # Added 2026-11-14
   shipyard = throw "'shipyard' has been renamed to/replaced by 'jumppad'"; # Converted to throw 2025-10-27
+  shira = throw "'shira' has been removed as it is archived upstream. Consider using 'yt-dlp' with --extract-audio, and a separate program like 'picard' to handle metadata."; # Added 2026-12-27
   shisho = throw "'shisho' has been removed, as it is archived upstream. Consider using 'semgrep', 'opengrep', or 'ast-grep' instead"; # Added 2026-04-28
   sic-image-cli = warnAlias "'sic-image-cli' has been renamed to 'imagineer'" imagineer; # Added 2026-03-29
   sickgear = throw "'sickgear' has been removed from Nixpkgs due to security concerns. See https://github.com/NixOS/nixpkgs/issues/560697 for details."; # Added 2026-09-13
