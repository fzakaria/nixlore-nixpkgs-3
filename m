From: "elysia" <3302843873@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tccplus: init at 0-unstable-2024-09-25
Date: Fri, 25 Dec 2026 14:40:34 +0000
Message-ID: <607241.patch.d74882f81c57@nixpkgs.nixlore.dev>
In-Reply-To: <607241@nixpkgs.nixlore.dev>
References: <607241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607241/commits/d74882f81c5797955e6f2079549a5ebb263a9bc6
X-GitHub-Login: NikoPit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: DeepSeek V4.1 Flash 1214 Free (opencode)
---
 pkgs/by-name/tc/tccplus/package.nix | 59 +++++++++++++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/tc/tccplus/package.nix

diff --git a/pkgs/by-name/tc/tccplus/package.nix b/pkgs/by-name/tc/tccplus/package.nix
new file mode 100644
index 000000000000..6e86d0953690
--- /dev/null
+++ b/pkgs/by-name/tc/tccplus/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  stdenv,
+  darwin,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation {
+  pname = "tccplus";
+  version = "0-unstable-2024-09-25";
+
+  src = fetchFromGitHub {
+    owner = "jslegendre";
+    repo = "tccplus";
+    rev = "62ad0a9b389d80d19df68ad2e518e89352c45cda";
+    hash = "sha256-YUzSHl0oNdaUz7LNlaPqG7/MUfdJeny9n4Mxbo6pWiI=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+  dontConfigure = true;
+
+  nativeBuildInputs = [ darwin.sigtool ];
+
+  buildPhase = ''
+    runHook preBuild
+    $CC -fobjc-arc -o tccplus.bin tccplus/main.m \
+      -framework Foundation -framework CoreServices
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 tccplus.bin "''${outputs[out]}/bin/tccplus"
+    runHook postInstall
+  '';
+
+  # TCC.framework checks the private entitlement embedded here before allowing
+  # changes to permission records.
+  postFixup = ''
+    codesign --entitlements tccplus/tccplus.entitlements -f -s - "''${outputs[out]}/bin/tccplus"
+  '';
+
+  meta = {
+    description = "TCC utility with extended capabilities to grant or reset permissions for any macOS app";
+    longDescription = ''
+      A command-line utility that calls private functions in macOS's
+      TCC.framework to grant or reset Transparency, Consent, and Control
+      permissions for any application bundle identifier. Changing these
+      records requires System Integrity Protection and Apple Mobile File
+      Integrity to be disabled.
+    '';
+    homepage = "https://github.com/jslegendre/tccplus";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.NikoPit ];
+    platforms = lib.platforms.darwin;
+    mainProgram = "tccplus";
+  };
+}
