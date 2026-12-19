From: "yarncat" <git@yarncat.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tangled-tg: init at 0.14.0
Date: Sat, 19 Dec 2026 17:26:45 +0000
Message-ID: <604735.patch.e1cb35a4dcab@nixpkgs.nixlore.dev>
In-Reply-To: <604735@nixpkgs.nixlore.dev>
References: <604735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604735/commits/e1cb35a4dcaba156f1cf6ece7f273133a594e564
X-GitHub-Login: yaaaarn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tangled-tg/package.nix | 71 ++++++++++++++++++++++++++
 1 file changed, 71 insertions(+)
 create mode 100644 pkgs/by-name/ta/tangled-tg/package.nix

diff --git a/pkgs/by-name/ta/tangled-tg/package.nix b/pkgs/by-name/ta/tangled-tg/package.nix
new file mode 100644
index 000000000000..15e223aa7f7e
--- /dev/null
+++ b/pkgs/by-name/ta/tangled-tg/package.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromTangled,
+  installShellFiles,
+  makeWrapper,
+  git,
+  openssh,
+  stdenv,
+  withMcp ? false,
+  ...
+}:
+buildGoModule (finalAttrs: {
+  pname = "tangled-tg";
+  version = "0.14.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromTangled {
+    did = "did:plc:g5uweck3xar3m745g43giuhr";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-O4f8CkYTJ/mDYt/WKeFqS8Yzi6qmGijWc88XWIt7AFw=";
+  };
+
+  vendorHash = "sha256-J6cQXYq2vsbjd1yrlFV4bdW6aEE9henQCnOWSD4pcH4=";
+  subPackages = [ "cmd/tg" ] ++ lib.optionals withMcp [ "cmd/tgmcp" ];
+
+  nativeBuildInputs = [
+    installShellFiles
+    makeWrapper
+  ];
+  nativeCheckInputs = [
+    git
+    openssh
+  ];
+
+  postInstall =
+    lib.concatMapStrings (bin: ''
+      wrapProgram "$out/bin/${bin}" --prefix PATH : ${
+        lib.makeBinPath [
+          git
+          openssh
+        ]
+      }
+    '') ([ "tg" ] ++ lib.optionals withMcp [ "tgmcp" ])
+    + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+      manPageDir=$(mktemp -d)
+      $out/bin/tg man "$manPageDir"
+      installManPage "$manPageDir"/*
+      installShellCompletion --cmd tg \
+        --bash <($out/bin/tg completion bash) \
+        --fish <($out/bin/tg completion fish) \
+        --zsh <($out/bin/tg completion zsh)
+    '';
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  meta = {
+    description =
+      if withMcp then "Terminal client and MCP server for Tangled" else "Terminal client for Tangled";
+    homepage = "https://tangled.org/aly.gg/tg";
+    changelog = "https://tangled.org/aly.gg/tg/tags/${finalAttrs.src.rev}";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.all;
+    mainProgram = "tg";
+    maintainers = with lib.maintainers; [ yarn ];
+  };
+})
