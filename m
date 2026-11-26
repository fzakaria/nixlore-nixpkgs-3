From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] vscodium-from-source: patch web shebangs
Date: Thu, 26 Nov 2026 19:56:18 +0000
Message-ID: <593801.patch.50798feed0b8@nixpkgs.nixlore.dev>
In-Reply-To: <593801@nixpkgs.nixlore.dev>
References: <593801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593801/commits/50798feed0b8bf19b443ca682b4efda932380928
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vs/vscodium-from-source/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vs/vscodium-from-source/package.nix b/pkgs/by-name/vs/vscodium-from-source/package.nix
index ace32fbff91b..ebcd2b63e7c3 100644
--- a/pkgs/by-name/vs/vscodium-from-source/package.nix
+++ b/pkgs/by-name/vs/vscodium-from-source/package.nix
@@ -507,7 +507,7 @@ stdenv.mkDerivation (
       cp -R -T "VSCode-linux-${vsBuildArch}/resources" "$out/share/vscodium/resources"
       mkdir -p "$out/bin"
       cat > "$out/bin/codium" <<'VSCODIUM_EOF'
-      #!/bin/sh
+      #!${stdenv.shell}
     ''
     # ELECTRON_RUN_AS_NODE runs Electron as plain node, so the CLI (out/cli.js)
     # can parse the arguments and then re-exec Electron for the GUI (cli.ts
@@ -517,8 +517,8 @@ stdenv.mkDerivation (
       exec ${electron}/bin/electron "${placeholder "out"}/share/vscodium/resources/app/out/cli.js" "$@"
       VSCODIUM_EOF
       chmod +x "$out/bin/codium"
-      patchShebangs "$out/bin"
       mkdir -p "$web"
+      patchShebangs "vscode-reh-web-linux-${vsBuildArch}/bin"
       cp -R -T "vscode-reh-web-linux-${vsBuildArch}" "$web"
       ln -sf "${nodejs}/bin/node" "$web/node"
       runHook postInstall
