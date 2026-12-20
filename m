From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wiiudownloader: init at 3.3
Date: Sun, 20 Dec 2026 18:13:59 +0000
Message-ID: <605149.patch.e86faee231a5@nixpkgs.nixlore.dev>
In-Reply-To: <605149@nixpkgs.nixlore.dev>
References: <605149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605149/commits/e86faee231a5ff0db256aa83b5b5e5eb7eb4ddc8
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wiiudownloader/package.nix | 39 ++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/wi/wiiudownloader/package.nix

diff --git a/pkgs/by-name/wi/wiiudownloader/package.nix b/pkgs/by-name/wi/wiiudownloader/package.nix
new file mode 100644
index 000000000000..04a80de3c534
--- /dev/null
+++ b/pkgs/by-name/wi/wiiudownloader/package.nix
@@ -0,0 +1,39 @@
+{
+  curl,
+  lib,
+  makeWrapper,
+  stdenvNoCC,
+  symlinkJoin,
+  wiiudownloader-unwrapped,
+}:
+let
+  titlesPath =
+    if stdenvNoCC.hostPlatform.isDarwin then
+      ''"$HOME/Library/Application Support/WiiUDownloader/titles.json"''
+    else
+      ''"''${XDG_CONFIG_HOME:-$HOME/.config}/WiiUDownloader/titles.json"'';
+in
+symlinkJoin {
+  pname = "wiiudownloader";
+  inherit (wiiudownloader-unwrapped) version;
+
+  nativeBuildInputs = [
+    # makeBinaryWrapper doesn't have --run
+    makeWrapper
+  ];
+
+  paths = [ wiiudownloader-unwrapped ];
+
+  postBuild = ''
+    wrapProgram $out/bin/WiiUDownloader --run '[ -e ${titlesPath} ] ||
+      ${lib.getExe curl} -4 --compressed -fsSL -H "User-Agent: NUSspliBuilder/2.2" \
+        "https://napi.v10lator.de/db?t=go" | '"$out"'/bin/.WiiUDownloader-wrapped_ --import-db - ||
+      echo "WiiUDownloader: could not fetch the title database" >&2'
+  '';
+
+  passthru = {
+    unwrapped = wiiudownloader-unwrapped;
+  };
+
+  inherit (wiiudownloader-unwrapped) meta;
+}
