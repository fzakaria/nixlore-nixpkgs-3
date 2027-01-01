From: "Yossi Eliaz" <zozo123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] boatfactory: init at 12.4.0
Date: Fri, 01 Jan 2027 06:49:51 +0000
Message-ID: <610064.patch.76505a1dda87@nixpkgs.nixlore.dev>
In-Reply-To: <610064@nixpkgs.nixlore.dev>
References: <610064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610064/commits/76505a1dda87ed7df8a5add5a3ead37d0339c623
X-GitHub-Login: zozo123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101064951.Ycp8W-uBVZrXKCp35jNhBnUCM9TlPF_O-shsR9MrlRk@z>

Assisted-by: Grok Bot
---
 pkgs/by-name/bo/boatfactory/package.nix | 67 +++++++++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/bo/boatfactory/package.nix

diff --git a/pkgs/by-name/bo/boatfactory/package.nix b/pkgs/by-name/bo/boatfactory/package.nix
new file mode 100644
index 000000000000..1216e03a4b54
--- /dev/null
+++ b/pkgs/by-name/bo/boatfactory/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoPatchelfHook,
+  versionCheckHook,
+}:
+let
+  platform =
+    {
+      aarch64-darwin = "darwin-arm64";
+      x86_64-darwin = "darwin-amd64";
+      aarch64-linux = "linux-arm64";
+      x86_64-linux = "linux-amd64";
+    }
+    .${stdenv.hostPlatform.system}
+      or (throw "boatfactory: unsupported system ${stdenv.hostPlatform.system}");
+
+  hash =
+    {
+      aarch64-darwin = "sha256-yTXb/pdpgsH92JQ4/D4emv8jC9bT46F76HzkTySwozc=";
+      x86_64-darwin = "sha256-UBLt9mEgyNW8tp2EdPlY95s2Ytw5I9k7c3SvYsZdimw=";
+      aarch64-linux = "sha256-ce4Dllr/nj9AK7JfePVxDqrjMzeIFZeBxZq6CNkMD2k=";
+      x86_64-linux = "sha256-0ou4h8GtDa8hMg7Q9BMcog6l5vceKBqewXwsw2Fxq/k=";
+    }
+    .${stdenv.hostPlatform.system}
+      or (throw "boatfactory: unsupported system ${stdenv.hostPlatform.system}");
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "boatfactory";
+  version = "12.4.0";
+
+  src = fetchurl {
+    url = "https://github.com/zozo123/boat-factory/releases/download/v${finalAttrs.version}/boatfactory-${platform}";
+    inherit hash;
+  };
+
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
+
+  dontUnpack = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 $src $out/bin/boatfactory
+    runHook postInstall
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  meta = {
+    description = "CLI that runs coding tasks in disposable Boat sandboxes";
+    homepage = "https://github.com/zozo123/boat-factory";
+    changelog = "https://github.com/zozo123/boat-factory/blob/main/CHANGELOG.md";
+    license = lib.licenses.mit;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ zozo123 ];
+    mainProgram = "boatfactory";
+    platforms = [
+      "aarch64-darwin"
+      "x86_64-darwin"
+      "aarch64-linux"
+      "x86_64-linux"
+    ];
+  };
+})
