From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscodium: allow using vscode extensions
Date: Sun, 05 Jan 2020 09:40:21 +0000
Message-ID: <76494.rc363080946@nixpkgs.nixlore.dev>
In-Reply-To: <76494.rc362904874@nixpkgs.nixlore.dev>
References: <76494@nixpkgs.nixlore.dev> <76494.rc362904874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76494#discussion_r363080946
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/with-extensions.nix b/pkgs/applications/editors/vscode/with-extensions.nix
> @@ -70,6 +70,6 @@ runCommand "${wrappedPkgName}-with-extensions-${wrappedPkgVersion}" {
>    ln -sT "${vscode}/share/applications/${executableName}.desktop" "$out/share/applications/${executableName}.desktop"
>    ln -sT "${vscode}/share/applications/${executableName}-url-handler.desktop" "$out/share/applications/${executableName}-url-handler.desktop"
>    makeWrapper "${vscode}/bin/${executableName}" "$out/bin/${executableName}" ${lib.optionalString (vscodeExtensions != []) ''
> -    --add-flags "--extensions-dir ${combinedExtensionsDrv}/share/${wrappedPkgName}/extensions"
> +    --add-flags "--extensions-dir ${combinedExtensionsDrv}/share/vscode/extensions"

how do you use vscode-with-extensions with vscode-insiders? When I do it like this:
```
{ pkgs ? import <nixpkgs> { config.allowUnfree = true; } }:

let
  vscode-insiders = ((pkgs.vscode.override {
      isInsiders = true;
    }).overrideAttrs (
      _: rec {
        name = "${pname}-${version}";
        pname = "vscode-insiders";
        version = "nightly";

        src = builtins.fetchurl {
          name = "VSCode_latest_linux-x64.tar.gz";
          url = "https://vscode-update.azurewebsites.net/latest/linux-x64/insider";
        };
      }
    ));
  extensions = [
    pkgs.vscode-extensions.bbenoist.Nix
  ];
  vscode-insiders-with-extensions = pkgs.vscode-with-extensions.override {
    vscode = vscode-insiders;
    vscodeExtensions = extensions;
  };
in
pkgs.mkShell {
  buildInputs = [
    vscode-insiders-with-extensions
  ];
}
```
Then the extensions are broken:
```
[nix-shell:~/nixpkgs-vscode]$ cat `which code-insiders`
#! /nix/store/j78ycszn9vgn0khl0lcpbd087x2mmr66-bash-4.4-p23/bin/bash -e
exec "/nix/store/ypi2jh6mzy9v5qq46w0pc3f0m9fjjg8g-vscode-insiders-nightly/bin/code-insiders"  --extensions-dir /nix/store/x8xnadwgpvprs0glp0m9nqyzxzm17m6v-vscode-insiders-extensions-nightly/share/vscode-insiders/extensions "$@"

[nix-shell:~/nixpkgs-vscode]$ ls /nix/store/x8xnadwgpvprs0glp0m9nqyzxzm17m6v-vscode-insiders-extensions-nightly/share/vscode-insiders/extensions
ls: cannot access '/nix/store/x8xnadwgpvprs0glp0m9nqyzxzm17m6v-vscode-insiders-extensions-nightly/share/vscode-insiders/extensions': No such file or directory

[nix-shell:~/nixpkgs-vscode]$ ls /nix/store/x8xnadwgpvprs0glp0m9nqyzxzm17m6v-vscode-insiders-extensions-nightly/share/vscode/extensions
bbenoist.Nix
```
So it seems this PR fixes that use case, rather than breaking it? Or is it common to use special 'insiders builds' of the extensions as well when running the vscode insiders build? Can you point me to an example of such an extension?
