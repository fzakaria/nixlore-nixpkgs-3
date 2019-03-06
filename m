From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: vscode: patch .desktop file to use absolute files.
Date: Wed, 06 Mar 2019 22:16:04 +0000
Message-ID: <56952.c470299250@nixpkgs.nixlore.dev>
In-Reply-To: <56952@nixpkgs.nixlore.dev>
References: <56952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56952#issuecomment-470299250
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works fine for `vscode` but this would break `vscode-with-extensions`. Also since you're patching for absolute paths, you should also patch this line [1] to be consistent.

```diff
diff --git a/pkgs/applications/editors/vscode/with-extensions.nix b/pkgs/applications/editors/vscode/with-extensions.nix
index 88bea0c0809..9ae4e619c71 100644
--- a/pkgs/applications/editors/vscode/with-extensions.nix
+++ b/pkgs/applications/editors/vscode/with-extensions.nix
@@ -67,7 +67,12 @@ runCommand "${wrappedPkgName}-with-extensions-${wrappedPkgVersion}" {
   mkdir -p "$out/share/pixmaps"
 
   ln -sT "${vscode}/share/pixmaps/code.png" "$out/share/pixmaps/code.png"
-  ln -sT "${vscode}/share/applications/${executableName}.desktop" "$out/share/applications/${executableName}.desktop"
+
+  substitute "${vscode}/share/applications/${executableName}.desktop" "$out/share/applications/${executableName}.desktop" \
+    --replace "${vscode}" "$out"
+  substitute "${vscode}/share/applications/${executableName}-url-handler.desktop" "$out/share/applications/${executableName}-url-handler.desktop" \
+    --replace "${vscode}" "$out"
+
   makeWrapper "${vscode}/bin/${executableName}" "$out/bin/${executableName}" ${lib.optionalString (vscodeExtensions != []) ''
     --add-flags "--extensions-dir ${combinedExtensionsDrv}/share/${wrappedPkgName}/extensions"
   ''}
```

[1] https://github.com/NixOS/nixpkgs/blob/6e3dec8fdd857ead3dd9b96d0f1bc07260313a35/pkgs/applications/editors/vscode/default.nix#L69
