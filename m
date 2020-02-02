From: "Markus Schneider" <mschneider@linkdot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mpv-plugin-bookmark: init at 20180320
Date: Sun, 02 Feb 2020 16:56:30 +0000
Message-ID: <79092.patch.c03129063bcc@nixpkgs.nixlore.dev>
In-Reply-To: <79092@nixpkgs.nixlore.dev>
References: <79092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79092/commits/c03129063bcc7c9e9c44b92f0e03b2deabb6cc7b
X-GitHub-Login: feijoas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/mpv/scripts/bookmark.nix            | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)
 create mode 100644 pkgs/applications/video/mpv/scripts/bookmark.nix

diff --git a/pkgs/applications/video/mpv/scripts/bookmark.nix b/pkgs/applications/video/mpv/scripts/bookmark.nix
new file mode 100644
index 000000000000..ef88aa8d9a80
--- /dev/null
+++ b/pkgs/applications/video/mpv/scripts/bookmark.nix
@@ -0,0 +1,24 @@
+{ stdenv, lib, fetchFromGitHub, mpv }:
+
+stdenv.mkDerivation rec {
+  name = "mpv-plugin-bookmark-${version}.lua";
+  version = "20180320";
+
+  src = fetchFromGitHub {
+    owner = "yozorayuki";
+    repo = "mpv-plugin-bookmark";
+    rev = "08fa0a415a4a220a91b8436ca681e3da92120b9d";
+    sha256 = "0ann6c2rajy36a6w72l2q6288r6v03ha278i5qh5hk6r9q6gkhy8";
+  };
+
+  installPhase = ''
+    cp bookmark.lua $out
+  '';
+
+  meta = with lib; {
+    description = "mpv plugin to record your playing history for each folder and you can choose resume to play next time";
+    homepage = https://github.com/yozorayuki/mpv-plugin-bookmark;
+    license = licenses.asl20;
+    maintainers = [ maintainers.mschneider ];
+  };
+}
\ No newline at end of file
