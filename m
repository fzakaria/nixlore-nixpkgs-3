From: "Ian Duncan" <ian@iankduncan.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Add meta info for noip package
Date: Fri, 27 Feb 2015 15:06:26 +0000
Message-ID: <6590.patch.5f218eaf9220@nixpkgs.nixlore.dev>
In-Reply-To: <6590@nixpkgs.nixlore.dev>
References: <6590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6590/commits/5f218eaf9220043d884924a1ecb7d87df8145a03
X-GitHub-Login: iand675
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                    | 1 +
 pkgs/tools/networking/noip/default.nix | 7 +++++++
 2 files changed, 8 insertions(+)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 54e74fb33115..75fdb60e84b2 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -85,6 +85,7 @@
   henrytill = "Henry Till <henrytill@gmail.com>";
   hinton = "Tom Hinton <t@larkery.com>";
   hrdinka = "Christoph Hrdinka <c.nix@hrdinka.at>";
+  iand675 = "Ian Duncan <ian@iankduncan.com>";
   ianwookim = "Ian-Woo Kim <ianwookim@gmail.com>";
   iElectric = "Domen Kozar <domen@dev.si>";
   iyzsong = "Song Wenwu <iyzsong@gmail.com>";
diff --git a/pkgs/tools/networking/noip/default.nix b/pkgs/tools/networking/noip/default.nix
index 91f9982a0baa..e2f1dc9cf1f6 100644
--- a/pkgs/tools/networking/noip/default.nix
+++ b/pkgs/tools/networking/noip/default.nix
@@ -16,4 +16,11 @@ stdenv.mkDerivation rec {
     '';
 
   enableParallelBuilding = true;
+
+  meta = with stdenv.lib; {
+    description = "Dynamic DNS daemon for no-ip accounts";
+    homepage = http://noip.com/download?page=linux;
+    license = stdenv.lib.licenses.gpl2;
+    maintainers = [ stdenv.lib.maintainers.iand675 ];
+  };
 }
