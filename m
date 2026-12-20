From: "Muhammad Talal Anwar" <noreply@talal.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ia-writer-duospace: 0-unstable-2018-07-21 -> 0-unstable-2023-06-16
Date: Sun, 20 Dec 2026 21:12:40 +0000
Message-ID: <605214.patch.146cdc9cde12@nixpkgs.nixlore.dev>
In-Reply-To: <605214@nixpkgs.nixlore.dev>
References: <605214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605214/commits/146cdc9cde127d6b290319429d7bc3bd9ba75f1b
X-GitHub-Login: talal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220211240.RxhICMVnEE9GgikZegSqVOWQQ-pGqeScZQAK43T3vjM@z>

---
 doc/release-notes/rl-2705.section.md           |  3 +++
 pkgs/by-name/ia/ia-writer-duospace/package.nix | 10 +++++-----
 2 files changed, 8 insertions(+), 5 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 827d094e52f0..16c796e43943 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -76,6 +76,9 @@
   CLI interface has changed, and coverage files generated before may be rejected.
   See the [upstream changelog](https://github.com/gcovr/gcovr/blob/8.9/CHANGELOG.rst) for details.
 
+- `ia-writer-duospace` has been updated from 0-unstable-2018-07-21 to 0-unstable-2023-06-16, matching upstream's rename to iA Writer Duo.
+  It now installs static (`iA Writer Duo S`) and variable (`iA Writer Duo V`) TrueType fonts instead of OpenType `iA Writer Duospace` fonts, so font configurations referencing `iA Writer Duospace` need to be updated.
+
 - `gpaste` has been updated from 45.5 to [51.3](https://github.com/Keruspe/GPaste/blob/v51.3/NEWS).
   It is now a GTK 4 and libadwaita application, which drops the GTK 3 `libgpaste-gtk3` library, and its D-Bus interface moved to `org.gnome.GPaste3`, so third-party clients need updating.
   The GNOME Shell extension requires GNOME Shell 51.
diff --git a/pkgs/by-name/ia/ia-writer-duospace/package.nix b/pkgs/by-name/ia/ia-writer-duospace/package.nix
index 422f2bbb036e..6ef45f8a05c2 100644
--- a/pkgs/by-name/ia/ia-writer-duospace/package.nix
+++ b/pkgs/by-name/ia/ia-writer-duospace/package.nix
@@ -6,20 +6,20 @@
 
 stdenvNoCC.mkDerivation {
   pname = "ia-writer-duospace";
-  version = "0-unstable-2018-07-21";
+  version = "0-unstable-2023-06-16";
 
   src = fetchFromGitHub {
     owner = "iaolo";
     repo = "iA-Fonts";
-    rev = "55edf60f544078ab1e14987bc67e9029a200e0eb";
-    hash = "sha256-/ifzOScILLuFkjFIgpy0ArCcelgealbpypKvZ46xApU=";
+    rev = "f32c04c3058a75d7ce28919ce70fe8800817491b";
+    hash = "sha256-2T165nFfCzO65/PIHauJA//S+zug5nUwPcg8NUEydfc=";
   };
 
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/share/fonts/opentype
-    cp "iA Writer Duospace/OTF (Mac)/"*.otf $out/share/fonts/opentype/
+    install -Dm644 "iA Writer Duo/Static/"*.ttf -t $out/share/fonts/truetype
+    install -Dm644 "iA Writer Duo/Variable/"*.ttf -t $out/share/fonts/truetype
 
     runHook postInstall
   '';
