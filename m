From: "VuiMuich" <vuimuich@quantentunnel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] subprocess-h: init at unstable-2026-08-14
Date: Fri, 18 Dec 2026 12:16:17 +0000
Message-ID: <604187.patch.2fce785f23f1@nixpkgs.nixlore.dev>
In-Reply-To: <604187@nixpkgs.nixlore.dev>
References: <604187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604187/commits/2fce785f23f178346a50af5049eef0d6bcd5b643
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218121617.0BsUYk7mKuHWIzSULAN6_SOvWIyYNB4gpjuNqOZU1Ho@z>

---
 pkgs/by-name/su/subprocess-h/package.nix | 35 ++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/su/subprocess-h/package.nix

diff --git a/pkgs/by-name/su/subprocess-h/package.nix b/pkgs/by-name/su/subprocess-h/package.nix
new file mode 100644
index 000000000000..0a7729b6591b
--- /dev/null
+++ b/pkgs/by-name/su/subprocess-h/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
+stdenv.mkDerivation {
+  pname = "subprocess-h";
+  version = "0-unstable-2026-08-14"; # commit date of the rev below
+
+  src = fetchFromGitHub {
+    owner = "sheredom";
+    repo = "subprocess.h";
+    rev = "0d76f78ff8b56d1240ffe6571d689c5e26299527";
+    hash = "sha256-RlkeMQgdrjuSHz3bedoke5RhjHVy/TJmhsZcPJ6Wr9o=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm644 subprocess.h $out/include/subprocess.h
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Single-header process launching library for C and C++";
+    homepage = "https://github.com/sheredom/subprocess.h";
+    maintainers = with lib.maintainers; [ vuimuich ];
+    license = lib.licenses.unlicense;
+    platforms = lib.platforms.all;
+  };
+}
