From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] devin-desktop: 3.16.16 -> 3.18.13
Date: Wed, 30 Dec 2026 21:11:18 +0000
Message-ID: <609576.patch.08a918838576@nixpkgs.nixlore.dev>
In-Reply-To: <609576@nixpkgs.nixlore.dev>
References: <609576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609576/commits/08a9188385769f36cc667ba58acf32376cd38df0
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/devin-desktop/info.json   | 16 ++++++++--------
 pkgs/by-name/de/devin-desktop/package.nix |  1 -
 2 files changed, 8 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/de/devin-desktop/info.json b/pkgs/by-name/de/devin-desktop/info.json
index 3d3d3736d12d..86fac7837533 100644
--- a/pkgs/by-name/de/devin-desktop/info.json
+++ b/pkgs/by-name/de/devin-desktop/info.json
@@ -1,14 +1,14 @@
 {
   "aarch64-darwin": {
-    "version": "3.16.16",
-    "vscodeVersion": "1.141.2",
-    "url": "https://windsurf-stable.codeiumdata.com/darwin-arm64/stable/37875ab7ce1e905092aec1eeb40198d22417fee3-7b0d0aa80610ce183564bd66dae8cdc3/Devin-darwin-arm64-3.16.16.zip",
-    "sha256": "fab90c60696c5d6a9b2359b817a2d9ea70d9dc305df470b5d3b35e4e900d1770"
+    "version": "3.18.13",
+    "vscodeVersion": "1.149.1",
+    "url": "https://windsurf-stable.codeiumdata.com/darwin-arm64/stable/ff4183aacc5a3ecc18c8e9f9a1e94136878b822a-960dfbb97cdd712c2dc19fc0635548f3/Devin-darwin-arm64-3.18.13.zip",
+    "sha256": "dc6729c3248df9ac6f9f61bb671132e9b24437f18067ee7da5368ddfa60a7cbe"
   },
   "x86_64-linux": {
-    "version": "3.16.16",
-    "vscodeVersion": "1.141.2",
-    "url": "https://windsurf-stable.codeiumdata.com/linux-x64/stable/37875ab7ce1e905092aec1eeb40198d22417fee3-7b0d0aa80610ce183564bd66dae8cdc3/Devin-linux-x64-3.16.16.tar.gz",
-    "sha256": "93be2354678d65edafc7f21e4477e6b615bd2b2e0f638f01c981dffc8f5ec383"
+    "version": "3.18.13",
+    "vscodeVersion": "1.149.1",
+    "url": "https://windsurf-stable.codeiumdata.com/linux-x64/stable/ff4183aacc5a3ecc18c8e9f9a1e94136878b822a-960dfbb97cdd712c2dc19fc0635548f3/Devin-linux-x64-3.18.13.tar.gz",
+    "sha256": "8a15acfd0e92d156363262cac0df7b34354f573604e533612acd67f59a46ecb9"
   }
 }
diff --git a/pkgs/by-name/de/devin-desktop/package.nix b/pkgs/by-name/de/devin-desktop/package.nix
index 4e6e289966d6..3482e02cf497 100644
--- a/pkgs/by-name/de/devin-desktop/package.nix
+++ b/pkgs/by-name/de/devin-desktop/package.nix
@@ -76,7 +76,6 @@ in
         autoPatchelf -- "$out"
         echo "Restoring static binaries"
         cp ./resources/app/extensions/windsurf/devin/bin/devin "$out/lib/devin-desktop/resources/app/extensions/windsurf/devin/bin/devin"
-        cp ./resources/app/extensions/windsurf/bin/language_server_linux_x64 "$out/lib/devin-desktop/resources/app/extensions/windsurf/bin/language_server_linux_x64"
 
         ln -sf "${lib.getExe fd}" "$out/lib/devin-desktop/resources/app/extensions/windsurf/bin/fd"
       '';
