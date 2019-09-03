From: "Symphorien Gibol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] desktopFileHook: error when the executable is not found
Date: Tue, 03 Sep 2019 23:23:05 +0000
Message-ID: <68035.patch.f41e93884aa5@nixpkgs.nixlore.dev>
In-Reply-To: <68035@nixpkgs.nixlore.dev>
References: <68035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68035/commits/f41e93884aa56b065f0ac357afff26b27d4002f4
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/setup-hooks/desktop-files.sh | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/setup-hooks/desktop-files.sh b/pkgs/build-support/setup-hooks/desktop-files.sh
index 9df806c5f226..3047c45bc1bd 100755
--- a/pkgs/build-support/setup-hooks/desktop-files.sh
+++ b/pkgs/build-support/setup-hooks/desktop-files.sh
@@ -46,7 +46,8 @@ patchDesktopFiles () {
                         fi;
                     done
                     if [[ -z $success ]]; then
-                        echo "Warning: $desktopFile has Exec=$execname which is not found in $dirs or is not executable.";
+                        echo "Error: $desktopFile has Exec=$execname which is not found in $dirs or is not executable.";
+                        exit 1;
                     fi;;
             esac
         done
