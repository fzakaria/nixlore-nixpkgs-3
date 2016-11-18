From: "Jos van den Oever" <jos@vandenoever.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/26] Fix qtwebengine depencency location
Date: Fri, 18 Nov 2016 14:37:33 +0000
Message-ID: <20531.patch.f466c628dab9@nixpkgs.nixlore.dev>
In-Reply-To: <20531@nixpkgs.nixlore.dev>
References: <20531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20531/commits/f466c628dab9a96966dd1d1e61aa12ea43536743
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/kde-5/applications/kdepim.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/desktops/kde-5/applications/kdepim.nix b/pkgs/desktops/kde-5/applications/kdepim.nix
index 91c274d527e4..b201c51493fa 100644
--- a/pkgs/desktops/kde-5/applications/kdepim.nix
+++ b/pkgs/desktops/kde-5/applications/kdepim.nix
@@ -125,5 +125,14 @@ kdeApp {
     qt5.qtx11extras
     syndication
   ];
-  propagatedUserEnvPkgs = [ akonadi kdepim-runtime ];
+  enableParallelBuilding = true;
+  propagatedUserEnvPkgs = [ akonadi kdepim-runtime qt5.qtwebengine ];
+  postInstall = ''
+    ln -s ${qt5.qtwebengine}/libexec/QtWebEngineProcess $out/bin
+    ln -s ${qt5.qtwebengine}/resources/icudtl.dat $out/bin
+    ln -s ${qt5.qtwebengine}/resources/qtwebengine_resources.pak $out/bin
+    ln -s ${qt5.qtwebengine}/resources/qtwebengine_resources_100p.pak $out/bin
+    ln -s ${qt5.qtwebengine}/resources/qtwebengine_resources_200p.pak $out/bin
+    ln -s ${qt5.qtwebengine}/translations/qtwebengine_locales $out/bin
+  '';
 }
