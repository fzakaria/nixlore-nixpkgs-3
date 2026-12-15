From: "Charlotte Hartmann Paludo" <git@charlotteharludo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] linux-voice-assistant: init at 2.2.1
Date: Tue, 15 Dec 2026 06:58:07 +0000
Message-ID: <602655.patch.d9f9b4305bc2@nixpkgs.nixlore.dev>
In-Reply-To: <602655@nixpkgs.nixlore.dev>
References: <602655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602655/commits/d9f9b4305bc2c3c4ae0effbc78298b262d93dc8c
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215065807.mJPoE-i57NNfWx-3KBbmbXnnDWx-4IlEtBt9pe6aidE@z>

---
 .../li/linux-voice-assistant/package.nix      | 81 +++++++++++++++++++
 1 file changed, 81 insertions(+)
 create mode 100644 pkgs/by-name/li/linux-voice-assistant/package.nix

diff --git a/pkgs/by-name/li/linux-voice-assistant/package.nix b/pkgs/by-name/li/linux-voice-assistant/package.nix
new file mode 100644
index 000000000000..3dacc311f98a
--- /dev/null
+++ b/pkgs/by-name/li/linux-voice-assistant/package.nix
@@ -0,0 +1,81 @@
+{
+  fetchFromGitHub,
+  iproute2,
+  lib,
+  python3Packages,
+  which,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "linux-voice-assistant";
+  version = "2.2.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "OHF-Voice";
+    repo = "linux-voice-assistant";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-bj3Wzh9IM/XZHsvk80YXMjmf0FGFK0j99KJ/oniWrVw=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+    setuptools-scm
+  ];
+
+  # Upstream pins an exact websockets version; nixpkgs is behind.
+  pythonRelaxDeps = [ "websockets" ];
+  # Provided by nixpkgs' `mpv`, whose dist name differs.
+  pythonRemoveDeps = [ "python-mpv" ];
+
+  dependencies = with python3Packages; [
+    aioesphomeapi
+    getmac
+    mpv # PyPI name: python-mpv
+    netifaces2
+    numpy
+    pulsectl-asyncio
+    pymicro-wakeword
+    pyopen-wakeword
+    soundcard
+    types-protobuf
+    webrtc-noise-gain
+    websockets
+    zeroconf
+  ];
+
+  # netifaces2 finds the default gateway by running `which ip` and `ip`.
+  makeWrapperArgs = [
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [
+      iproute2
+      which
+    ])
+  ];
+
+  # Default wake word and sound directories resolve to the module's parent (site-packages here), but the wheel doesn't ship them.
+  postInstall = ''
+    cp -r wakewords sounds $out/${python3Packages.python.sitePackages}/
+  '';
+
+  nativeCheckInputs = with python3Packages; [
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  enabledTestPaths = [ "tests/unit" ];
+
+  pythonImportsCheck = [ "linux_voice_assistant" ];
+
+  meta = {
+    description = "Linux voice assistant for Home Assistant using the ESPHome protocol";
+    homepage = "https://github.com/OHF-Voice/linux-voice-assistant";
+    changelog = "https://github.com/OHF-Voice/linux-voice-assistant/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ charludo ];
+    mainProgram = "linux-voice-assistant";
+    platforms = lib.platforms.linux;
+  };
+})
