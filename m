From: "goodandready" <35633661+GooDAnDReaDY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] voicedeck: init at 0.2.6
Date: Tue, 15 Dec 2026 13:50:30 +0000
Message-ID: <602780.patch.a285319f2f6c@nixpkgs.nixlore.dev>
In-Reply-To: <602780@nixpkgs.nixlore.dev>
References: <602780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602780/commits/a285319f2f6c50bb0f4128eb6dbb65d164f5e052
X-GitHub-Login: GooDAnDReaDY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215135030.sn2vvd_YAzblbuELh6Xq-OkGm1BgfGXmZ4hWX9M9lMA@z>

---
 maintainers/maintainer-list.nix       |  5 +++++
 pkgs/by-name/vo/voicedeck/package.nix | 32 +++++++++++++++++++++++++++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/vo/voicedeck/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 86de3fc8b7d8..6acd66bd944d 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -10967,6 +10967,11 @@
     githubId = 133613491;
     name = "Tonii Bittersweet";
   };
+  GooDAnDReaDY = {
+    github = "GooDAnDReaDY";
+    githubId = 35633661;
+    name = "Vadim";
+  };
   goodrone = {
     email = "goodrone@gmail.com";
     github = "goodrone";
diff --git a/pkgs/by-name/vo/voicedeck/package.nix b/pkgs/by-name/vo/voicedeck/package.nix
new file mode 100644
index 000000000000..3fa60b686f3e
--- /dev/null
+++ b/pkgs/by-name/vo/voicedeck/package.nix
@@ -0,0 +1,32 @@
+{ lib, appimageTools, fetchurl }:
+
+let
+  pname = "voicedeck";
+  version = "0.2.6";
+  src = fetchurl {
+    url = "https://github.com/GooDAnDReaDY/VoiceDeck/releases/download/v${version}/VoiceDeck_${version}_amd64.AppImage";
+    hash = "sha256-wl75d0c05rUKCJsPCJpS3cx9zngPvNMYxreNB2XnG+k=";
+  };
+  appimageContents = appimageTools.extractType2 {
+    inherit pname version src;
+  };
+in
+appimageTools.wrapType2 {
+  inherit pname version src;
+
+  extraInstallCommands = ''
+    install -m 444 -D ${appimageContents}/VoiceDeck.desktop $out/share/applications/voicedeck.desktop
+    install -m 444 -D ${appimageContents}/voicedeck.png $out/share/icons/hicolor/512x512/apps/voicedeck.png
+    substituteInPlace $out/share/applications/voicedeck.desktop       --replace-fail 'Exec=voicedeck' "Exec=$out/bin/voicedeck"
+  '';
+
+  meta = with lib; {
+    description = "Local-first voice-to-text for Windows and Linux";
+    homepage = "https://voicedeck.dev";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ GooDAnDReaDY ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "voicedeck";
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+  };
+}
