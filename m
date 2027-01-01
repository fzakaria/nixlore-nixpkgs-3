From: "Nikos" <nikoshell20@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] stay: init at 0.1.0
Date: Fri, 01 Jan 2027 13:24:27 +0000
Message-ID: <610149.patch.b1be03aea9ef@nixpkgs.nixlore.dev>
In-Reply-To: <610149@nixpkgs.nixlore.dev>
References: <610149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610149/commits/b1be03aea9ef7c14bb483e880f00b96e6c12f0cc
X-GitHub-Login: nikoshell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stay/package.nix | 64 ++++++++++++++++++++++++++++++++
 1 file changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/st/stay/package.nix

diff --git a/pkgs/by-name/st/stay/package.nix b/pkgs/by-name/st/stay/package.nix
new file mode 100644
index 000000000000..08641db64db8
--- /dev/null
+++ b/pkgs/by-name/st/stay/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  clangStdenv,
+  fetchFromGitHub,
+  fetchurl,
+  autoPatchelfHook,
+}:
+let
+  pname = "stay";
+  version = "0.1.0";
+  bloodVersion = "0.0.30";
+
+  bloodToolchain = fetchurl {
+    url = "https://github.com/anomalyco/blood/releases/download/v${bloodVersion}/blood-${bloodVersion}-linux-x86_64.tar.gz";
+    hash = "sha256-Y0cJpd89zqC2kirW1IxCbP6SmH8UV8ShPmeKtJFc8as=";
+  };
+in
+clangStdenv.mkDerivation {
+  inherit pname version;
+
+  src = fetchFromGitHub {
+    owner = "nikoshell";
+    repo = "stay";
+    tag = version;
+    hash = "sha256-9O1dadcHEQLmwiazp+WEpWlWexWkj6ei6xcY01ww2DI=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [ autoPatchelfHook ];
+  buildInputs = [ clangStdenv.cc.cc.lib ];
+
+  dontConfigure = true;
+
+  buildPhase = ''
+    runHook preBuild
+    mkdir -p .blood-toolchain
+    tar -xzf ${bloodToolchain} -C .blood-toolchain
+    autoPatchelf .blood-toolchain
+    export HOME="$TMPDIR"
+    export XDG_CACHE_HOME="$TMPDIR/.cache"
+    export BLOOD_CC="${clangStdenv.cc}/bin/clang"
+    ./.blood-toolchain/blood build -o stay
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 stay "$out/bin/stay"
+    install -Dm644 README.md "$out/share/doc/stay/README.md"
+    install -Dm644 LICENSE "$out/share/doc/stay/LICENSE"
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Persistent terminal sessions for Linux, written in Blood";
+    homepage = "https://github.com/nikoshell/stay";
+    license = lib.licenses.mit;
+    mainProgram = "stay";
+    platforms = [ "x86_64-linux" ];
+    maintainers = with lib.maintainers; [ nikoshell ];
+  };
+}
