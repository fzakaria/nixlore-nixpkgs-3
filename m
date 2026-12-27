From: "gothpony" <373143378+ihatemicroslop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] claude-desktop: init at 20.3155.1
Date: Sun, 27 Dec 2026 12:38:49 +0000
Message-ID: <608029.patch.347668757cb4@nixpkgs.nixlore.dev>
In-Reply-To: <608029@nixpkgs.nixlore.dev>
References: <608029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608029/commits/347668757cb4659ca2ebc75e81f4d84692b6b917
X-GitHub-Login: ihatemicroslop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227123849.bN1x0y11k4WfKMGC4xGbv7iY9mbiB5r2bwccefyA54M@z>

---
 maintainers/maintainer-list.nix            |  6 ++
 pkgs/by-name/cl/claude-desktop/package.nix | 89 ++++++++++++++++++++++
 2 files changed, 95 insertions(+)
 create mode 100644 pkgs/by-name/cl/claude-desktop/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 1a62293c79f6..94f46915b55e 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -12466,6 +12466,12 @@
     githubId = 5345170;
     name = "Igor Sharonov";
   };
+  ihatemicroslop = {
+    email = "ihatemicroplasticslop@proton.me";
+    github = "ihatemicroslop";
+    githubId = 373143378;
+    name = "ihatemicroslop";
+  };
   iimog = {
     email = "iimog@iimog.org";
     github = "iimog";
diff --git a/pkgs/by-name/cl/claude-desktop/package.nix b/pkgs/by-name/cl/claude-desktop/package.nix
new file mode 100644
index 000000000000..7aa6ccc2e4f0
--- /dev/null
+++ b/pkgs/by-name/cl/claude-desktop/package.nix
@@ -0,0 +1,89 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  dpkg,
+  autoPatchelfHook,
+  makeWrapper,
+  alsa-lib,
+  at-spi2-atk,
+  cups,
+  gtk3,
+  libgbm,
+  libcap_ng,
+  libsecret,
+  libseccomp,
+  libxkbcommon,
+  nss,
+  libGL,
+  libx11,
+  libxcomposite,
+  libxdamage,
+  libxext,
+  libxfixes,
+  libxrandr,
+  libxcb,
+  pipewire,
+  systemd,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "claude-desktop";
+  version = "20.3155.1";
+  src = fetchurl {
+    url = "https://downloads.claude.ai/claude-desktop/apt/stable/pool/main/c/claude-desktop/claude-desktop_20.3155.1_amd64.deb";
+    hash = "sha256-tBgsN6OKmKSLSODVePSlr5fsaZT53FkKNIfuDsQnaoI=";
+  };
+
+  nativeBuildInputs = [
+    dpkg
+    autoPatchelfHook
+    makeWrapper
+
+  ];
+  buildInputs = [
+    alsa-lib
+    at-spi2-atk
+    cups
+    gtk3
+    libgbm
+    libcap_ng
+    libsecret
+    libseccomp
+    libxkbcommon
+    nss
+    libx11
+    libxcomposite
+    libxdamage
+    libxext
+    libxfixes
+    libxrandr
+    libxcb
+    pipewire
+  ];
+  runtimeDependencies = [
+    libGL
+    (lib.getLib systemd)
+  ];
+  unpackPhase = ''
+    runHook preUnpack
+    dpkg-deb --fsys-tarfile $src | tar -x --no-same-owner --no-same-permissions
+    runHook postUnpack
+  '';
+  installPhase = ''
+        runHook preInstall
+            mkdir -p $out
+    cp -r usr/. $out/
+        wrapProgram $out/bin/claude-desktop \
+      --prefix XDG_DATA_DIRS : "${gtk3}/share/gsettings-schemas/${gtk3.name}"
+      runHook postInstall
+  '';
+  meta = {
+    description = "Desktop app for Claude";
+    homepage = "https://claude.com/download";
+    license = lib.licenses.unfree;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "claude-desktop";
+    maintainers = [ lib.maintainers.ihatemicroslop ];
+  };
+})
