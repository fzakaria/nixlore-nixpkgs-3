From: "yippii" <liboris20@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] notion-calendar-app: init at 1.144.0
Date: Fri, 13 Nov 2026 22:18:57 +0000
Message-ID: <587863.patch.0fb2e10b321b@nixpkgs.nixlore.dev>
In-Reply-To: <587863@nixpkgs.nixlore.dev>
References: <587863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587863/commits/0fb2e10b321b8b08434cf7d1dcc2f7da989e97f1
X-GitHub-Login: yippii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261113221857.IPTJnBuNivRsGU9jUxbqKokt0PPuJ1yQibyOXjgYYds@z>

---
 .../no/notion-calendar-app/package.nix        | 39 +++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/no/notion-calendar-app/package.nix

diff --git a/pkgs/by-name/no/notion-calendar-app/package.nix b/pkgs/by-name/no/notion-calendar-app/package.nix
new file mode 100644
index 000000000000..6b2231016c57
--- /dev/null
+++ b/pkgs/by-name/no/notion-calendar-app/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  undmg,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "notion-calendar-app";
+  version = "1.144.0";
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchurl {
+    url = "https://calendar-desktop-release.notion-static.com/Notion%20Calendar-${finalAttrs.version}-arm64.dmg";
+    hash = "sha256-KplrhTzGvRh9T6Jswx1SCrB+epx1NgzKE8jDOgyFzeE=";
+  };
+
+  sourceRoot = ".";
+  nativeBuildInputs = [ undmg ];
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/Applications
+    mv Notion\ Calendar.app $out/Applications
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Time, scheduling, and tasks — all in one beautiful calendar.";
+    homepage = "https://www.notion.com/product/calendar";
+    license = lib.licenses.unfree;
+    maintainers = [ lib.maintainers.yippii ];
+    platforms = [
+      "aarch64-darwin"
+    ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
