From: "Petr Hodina" <petr.hodina@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] umtp-responder: init at 1.8.1
Date: Thu, 17 Dec 2026 14:40:01 +0000
Message-ID: <603797.patch.a4a2ab1b6509@nixpkgs.nixlore.dev>
In-Reply-To: <603797@nixpkgs.nixlore.dev>
References: <603797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603797/commits/a4a2ab1b6509b4ffe49bcf837766fb1c0ac56de9
X-GitHub-Login: phodina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Petr Hodina <petr.hodina@protonmail.com>
---
 pkgs/by-name/um/umtp-responder/package.nix | 49 ++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/um/umtp-responder/package.nix

diff --git a/pkgs/by-name/um/umtp-responder/package.nix b/pkgs/by-name/um/umtp-responder/package.nix
new file mode 100644
index 000000000000..430c8fbd735f
--- /dev/null
+++ b/pkgs/by-name/um/umtp-responder/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  systemd,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "umtp-responder";
+  version = "1.8.1";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "viveris";
+    repo = "uMTP-Responder";
+    tag = "umtprd-${finalAttrs.version}";
+    hash = "sha256-kZXuEgyxNHKbuZjoMpOVjt6ygiar73/C1FsF942pjFM=";
+  };
+
+  # systemd notify support
+  makeFlags = [ "SYSTEMD=1" ];
+
+  buildInputs = [ systemd ];
+
+  strictDeps = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 umtprd -t $out/bin
+    install -Dm644 conf/umtprd.conf $out/share/umtp-responder/umtprd.conf
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Lightweight USB Media Transfer Protocol (MTP) responder daemon for GNU/Linux";
+    homepage = "https://github.com/viveris/uMTP-Responder";
+    changelog = "https://github.com/viveris/uMTP-Responder/blob/master/Release-notes.txt";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ phodina ];
+    platforms = lib.platforms.linux;
+    mainProgram = "umtprd";
+  };
+})
