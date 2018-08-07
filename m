From: "Unknown" <khronosforce@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] rclone-browser: init at 1.2
Date: Tue, 07 Aug 2018 05:23:00 +0000
Message-ID: <44589.patch.16963890523f@nixpkgs.nixlore.dev>
In-Reply-To: <44589@nixpkgs.nixlore.dev>
References: <44589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44589/commits/16963890523faa68b9629c4d18874847cdc1c4ba
X-GitHub-Login: Drakonis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/sync/rclone/browser.nix        | 20 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  3 ++-
 2 files changed, 22 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/applications/networking/sync/rclone/browser.nix

diff --git a/pkgs/applications/networking/sync/rclone/browser.nix b/pkgs/applications/networking/sync/rclone/browser.nix
new file mode 100644
index 000000000000..af359d867940
--- /dev/null
+++ b/pkgs/applications/networking/sync/rclone/browser.nix
@@ -0,0 +1,20 @@
+{ stdenv, fetchFromGitHub , rclone, qt5,cmake  }:
+
+stdenv.mkDerivation rec {
+  name = "rclone-browser-${version}";
+  version = "1.2";
+
+  src = fetchFromGitHub {
+    owner = "mmozeiko";
+    repo = "RcloneBrowser";
+    rev = "${version}";
+    sha256 = "1ldradd5c606mfkh46y4mhcvf9kbjhamw0gahksp9w43h5dh3ir7";
+  };
+  buildInputs = [ qt5.qtbase cmake ];
+  meta = with stdenv.lib; {
+    description = "Graphical Frontend to Rclone written in Qt";
+    homepage = https://github.com/mmozeiko/RcloneBrowser;
+    license = licenses.unlicense;
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 074316be3cea..072e3dc5ea10 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18129,7 +18129,8 @@ with pkgs;
   };
 
   rclone = callPackage ../applications/networking/sync/rclone { };
-
+  rclone-browser = callPackage ../applications/networking/sync/rclone/browser.nix { };
+  
   rcs = callPackage ../applications/version-management/rcs { };
 
   rdesktop = callPackage ../applications/networking/remote/rdesktop { };
