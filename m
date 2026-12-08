From: "Ninja3047" <1284324+Ninja3047@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ida-pro: fix desktop icon on Linux
Date: Tue, 08 Dec 2026 22:40:49 +0000
Message-ID: <599610.patch.f281f503df01@nixpkgs.nixlore.dev>
In-Reply-To: <599610@nixpkgs.nixlore.dev>
References: <599610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599610/commits/f281f503df01bb5b01b81db24c4add4b52590ffc
X-GitHub-Login: Ninja3047
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208224049.TsRKD6Ika1Zdh0EGS4vHyHOVg17d4E9WY1TXf7URb28@z>

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/id/ida-pro/linux.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/id/ida-pro/linux.nix b/pkgs/by-name/id/ida-pro/linux.nix
index d0f476c1e3d8..87a2bdbd2446 100644
--- a/pkgs/by-name/id/ida-pro/linux.nix
+++ b/pkgs/by-name/id/ida-pro/linux.nix
@@ -49,6 +49,7 @@ pkgs.stdenv.mkDerivation rec {
   desktopItem = pkgs.makeDesktopItem {
     name = "ida-pro";
     exec = "ida";
+    icon = pname;
     comment = meta.description;
     desktopName = "IDA Pro";
     genericName = "Interactive Disassembler";
@@ -153,6 +154,8 @@ pkgs.stdenv.mkDerivation rec {
 
     ${patchScript}
 
+    install -Dm644 "$IDADIR/appico.png" "$out/share/icons/hicolor/128x128/apps/${pname}.png"
+
     # Link the exported libraries to the output.
     for lib in $IDADIR/*.so $IDADIR/*.so.6; do
       ln -s $lib $out/lib/$(basename $lib)
