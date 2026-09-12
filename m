From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rune-editor: init at 1.4.4
Date: Sat, 12 Sep 2026 12:26:31 +0000
Message-ID: <562574.patch.cd461c94267b@nixpkgs.nixlore.dev>
In-Reply-To: <562574@nixpkgs.nixlore.dev>
References: <562574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562574/commits/cd461c94267b50850352679463bf1aed3f9d3612
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rune-editor/package.nix | 109 ++++++++++++++++++++++++
 1 file changed, 109 insertions(+)
 create mode 100644 pkgs/by-name/ru/rune-editor/package.nix

diff --git a/pkgs/by-name/ru/rune-editor/package.nix b/pkgs/by-name/ru/rune-editor/package.nix
new file mode 100644
index 000000000000..bc2e3cd743d8
--- /dev/null
+++ b/pkgs/by-name/ru/rune-editor/package.nix
@@ -0,0 +1,109 @@
+{
+  lib,
+  buildGo127Module,
+  fetchFromGitHub,
+  libGL,
+  wayland,
+  libxkbcommon,
+  libx11,
+  libxrandr,
+  libxcursor,
+  libxinerama,
+  libxi,
+  libxxf86vm,
+  pkg-config,
+  makeBinaryWrapper,
+  nix-update-script,
+}:
+let
+  # vendored go-tree-sitter links against a tree-sitter version older than the one in Nixpkgs
+  tree-sitter-src = fetchFromGitHub {
+    owner = "tree-sitter";
+    repo = "tree-sitter";
+    tag = "v0.25.1";
+    hash = "sha256-xnUhiIeRxD4ZKMUQ6pNEetDqiFqiJsa57BRM2zqNFro=";
+  };
+in
+buildGo127Module (finalAttrs: {
+  pname = "rune-editor";
+  version = "1.4.4";
+
+  src = fetchFromGitHub {
+    owner = "unstablebuild";
+    repo = "rune";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-t2J0lOSfl8tVdE7oYoPfSUvqTUj2tJjdjXYqwmJxA44=";
+  };
+
+  vendorHash = "sha256-dLvG6+3IPL5AplUmI9DKWzGVx94fsdJuMwNh7hKEyH0=";
+
+  postPatch = ''
+    substituteInPlace deploy/rune-linux/rune.desktop --replace-fail 'Exec=rune' "${placeholder "out"}/bin/rune"
+  '';
+
+  preBuild = ''
+    export CGO_CFLAGS="$CGO_CFLAGS -I${tree-sitter-src}/lib/src -I${tree-sitter-src}/lib/include"
+  '';
+
+  buildPhase =
+    let
+      commonLdFlags = lib.concatMapStringsSep " " (f: "-X ${f}") [
+        "unstable.build/rune/internal/debug.Tag=v${finalAttrs.version}"
+        "unstable.build/rune/internal/debug.Commit=Nixpkgs"
+        "unstable.build/rune/internal/debug.BuildDate=$(date -u -d \"@$SOURCE_DATE_EPOCH\" +%Y-%m-%dT%H:%M:%SZ)"
+      ];
+    in
+    ''
+      runHook preBuild
+
+      make -e rune COMMON_LDFLAGS="${commonLdFlags}"
+
+      runHook postBuild
+    '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D ./bin/rune -t $out/bin
+    wrapProgram $out/bin/rune --prefix LD_LIBRARY_PATH : ${
+      lib.makeLibraryPath [
+        libGL
+        libx11
+      ]
+    }
+
+    install -Dm644 deploy/rune-linux/rune.desktop -t $out/share/applications
+
+    runHook postInstall
+  '';
+
+  nativeBuildInputs = [
+    pkg-config
+    makeBinaryWrapper
+  ];
+
+  buildInputs = [
+    libGL
+    wayland
+    libxkbcommon
+    libx11
+    libxrandr
+    libxcursor
+    libxinerama
+    libxi
+    libxxf86vm
+  ];
+
+  __structuredAttrs = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "The development environment for pros";
+    homepage = "https://github.com/unstablebuild/rune";
+    changelog = "https://github.com/unstablebuild/rune/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ higherorderlogic ];
+    mainProgram = "rune";
+  };
+})
