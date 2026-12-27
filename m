From: "Akari202" <akaritwo0two@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] times-new-bastard: init at 1.0
Date: Sun, 27 Dec 2026 23:29:20 +0000
Message-ID: <608269.patch.a93c366754b0@nixpkgs.nixlore.dev>
In-Reply-To: <608269@nixpkgs.nixlore.dev>
References: <608269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608269/commits/a93c366754b0f2dd8222e6cfd7bfaae0c729cf74
X-GitHub-Login: Akari202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

times-new-bastard: use installFonts
---
 pkgs/by-name/ti/times-new-bastard/package.nix | 32 +++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/ti/times-new-bastard/package.nix

diff --git a/pkgs/by-name/ti/times-new-bastard/package.nix b/pkgs/by-name/ti/times-new-bastard/package.nix
new file mode 100644
index 000000000000..472b7ffd9516
--- /dev/null
+++ b/pkgs/by-name/ti/times-new-bastard/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchzip,
+  installFonts,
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
+  nativeBuildInputs = [ installFonts ];
+  dontInstallWebfonts = true;
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    homepage = "https://github.com/weiweihuanghuang/Times-New-Bastard";
+    description = "It's Times New Roman but every seventh letter is jarringly sans serif";
+    license = lib.licenses.agpl3Only;
+    platforms = lib.platforms.all;
+    maintainers = [ lib.maintainers.akari202 ];
+  };
+}
