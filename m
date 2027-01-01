From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] electron-bin: keep license files on darwin
Date: Fri, 01 Jan 2027 12:36:03 +0000
Message-ID: <610133.patch.7fb8cbe0d027@nixpkgs.nixlore.dev>
In-Reply-To: <610133@nixpkgs.nixlore.dev>
References: <610133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610133/commits/7fb8cbe0d027f9cfbe6f39f3a58a0f8dbf028937
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/development/tools/electron/binary/generic.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/tools/electron/binary/generic.nix b/pkgs/development/tools/electron/binary/generic.nix
index cf8860c50a09..885d00ad12df 100644
--- a/pkgs/development/tools/electron/binary/generic.nix
+++ b/pkgs/development/tools/electron/binary/generic.nix
@@ -201,6 +201,9 @@ let
     buildCommand = ''
       mkdir -p $out/Applications
       unzip $src
+      # electron-builder keeps the licenses here too, and only copies the app
+      mv LICENSE Electron.app/Contents/Resources/LICENSE.electron.txt
+      mv LICENSES.chromium.html Electron.app/Contents/Resources
       mv Electron.app $out/Applications
       mkdir -p $out/bin
       makeWrapper $out/Applications/Electron.app/Contents/MacOS/Electron $out/bin/electron
