From: "Thomas Tuegel" <ttuegel@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/45] qttools: move runtime tools in postFixup
Date: Fri, 02 Jun 2017 23:00:14 +0000
Message-ID: <26336.patch.7dc961b310f3@nixpkgs.nixlore.dev>
In-Reply-To: <26336@nixpkgs.nixlore.dev>
References: <26336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26336/commits/7dc961b310f377e31850e38472afc729b3c3085b
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-5/5.8/qttools/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/qt-5/5.8/qttools/default.nix b/pkgs/development/libraries/qt-5/5.8/qttools/default.nix
index 6c0f540e79b6..8c231271607c 100644
--- a/pkgs/development/libraries/qt-5/5.8/qttools/default.nix
+++ b/pkgs/development/libraries/qt-5/5.8/qttools/default.nix
@@ -7,7 +7,8 @@ qtSubmodule {
   qtInputs = [ qtbase ];
   outputs = [ "out" "dev" "bin" ];
   patches = copyPathsToStore (readPathsFromFile ./. ./series);
-  postInstall = ''
+  # qmake moves all binaries to $dev in preFixup
+  postFixup = ''
     moveToOutput "bin/qdbus" "$bin"
     moveToOutput "bin/qtpaths" "$bin"
   '';
