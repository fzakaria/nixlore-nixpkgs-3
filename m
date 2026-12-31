From: "llamato" <tguessbacher@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Init: tek4010 at 1.9-unstable-2026-03-17
Date: Thu, 31 Dec 2026 07:28:08 +0000
Message-ID: <609731.patch.f50111337d93@nixpkgs.nixlore.dev>
In-Reply-To: <609731@nixpkgs.nixlore.dev>
References: <609731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609731/commits/f50111337d9320fc339aee4c8e6957c899f59b73
X-GitHub-Login: Llamato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tek4010/package.nix | 53 +++++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/te/tek4010/package.nix

diff --git a/pkgs/by-name/te/tek4010/package.nix b/pkgs/by-name/te/tek4010/package.nix
new file mode 100644
index 000000000000..1b890c6d9ab3
--- /dev/null
+++ b/pkgs/by-name/te/tek4010/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  wrapGAppsHook3,
+  gtk3,
+}:
+stdenv.mkDerivation {
+  pname = "tek4010";
+  version = "1.9-unstable-2026-03-17";
+
+  src = fetchFromGitHub {
+    owner = "Llamato";
+    repo = "Tek4010";
+    rev = "60fa327390de8b9c9d4b4e6a4e2d34411af294e5";
+    hash = "sha256-5wUEIdiZSbC2yq0pCU2lVdwaa+QEADIZOqEGYa7mH4c=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    pkg-config
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    gtk3
+  ];
+
+  postPatch = ''
+    substituteInPlace makefile --replace-fail 'pkg-config' "${pkg-config}/bin/pkg-config"
+  '';
+
+  makeFlags = [
+    "CC=${stdenv.cc.targetPrefix}cc"
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 tek4010 $out/bin/tek4010
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Tektronix 4010 storage-tube terminal emulator";
+    homepage = "https://github.com/Llamato/Tek4010";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ llamato ];
+    platforms = platforms.linux ++ platforms.darwin;
+  };
+}
