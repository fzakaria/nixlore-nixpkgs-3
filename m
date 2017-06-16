From: "romildo" <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qtcreator: use full executable path in the desktop file
Date: Fri, 16 Jun 2017 11:56:32 +0000
Message-ID: <26627.patch.5a0d48f925b6@nixpkgs.nixlore.dev>
In-Reply-To: <26627@nixpkgs.nixlore.dev>
References: <26627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26627/commits/5a0d48f925b6c9863d701da55ad1281b44c63d39
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/qtcreator/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/qtcreator/default.nix b/pkgs/development/qtcreator/default.nix
index 49eae5aeaf1a..6fadf530ed00 100644
--- a/pkgs/development/qtcreator/default.nix
+++ b/pkgs/development/qtcreator/default.nix
@@ -36,6 +36,8 @@ stdenv.mkDerivation rec {
   '';
 
   postInstall = ''
+    substituteInPlace $out/share/applications/org.qt-project.qtcreator.desktop \
+      --replace "Exec=qtcreator" "Exec=$out/bin/qtcreator"
     wrapQtProgram $out/bin/qtcreator
   '';
 
