From: "Akari202" <akaritwo0two@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] times-new-bastard: init at 1.0
Date: Sun, 27 Dec 2026 23:29:20 +0000
Message-ID: <608269.patch.3cf43038f2d8@nixpkgs.nixlore.dev>
In-Reply-To: <608269@nixpkgs.nixlore.dev>
References: <608269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608269/commits/3cf43038f2d86197c6d97ed9e40230808fb663fc
X-GitHub-Login: Akari202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/times-new-bastard/package.nix | 36 +++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/ti/times-new-bastard/package.nix

diff --git a/pkgs/by-name/ti/times-new-bastard/package.nix b/pkgs/by-name/ti/times-new-bastard/package.nix
new file mode 100644
index 000000000000..88dd1dfc6576
--- /dev/null
+++ b/pkgs/by-name/ti/times-new-bastard/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchzip,
+}:
+let
+  version = "1.0";
+in
+stdenvNoCC.mkDerivation {
+  pname = "times-new-bastard";
+  inherit version;
+
+  src = fetchzip {
+    url = "https://github.com/weiweihuanghuang/Times-New-Bastard/releases/download/v${version}/TimesNewBastardv${version}.zip";
+    hash = "sha256-1qY2f6ICz6MBWAMtpFCD4BOOa5+FNp9DoNY/YRU1RCU=";
+    stripRoot = false;
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 *.otf -t $out/share/fonts/opentype
+
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://github.com/weiweihuanghuang/Times-New-Bastard";
+    description = "It's Times New Roman but every seventh letter is jarringly sans serif";
+    license = lib.licenses.agpl3Only;
+    platforms = lib.platforms.all;
+    maintainers = [ lib.maintainers.akari202 ];
+  };
+
+  strictDeps = true;
+}
