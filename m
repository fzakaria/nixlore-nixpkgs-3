From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscodium: allow using vscode extensions
Date: Sat, 04 Jan 2020 11:11:47 +0000
Message-ID: <76494.rc363029578@nixpkgs.nixlore.dev>
In-Reply-To: <76494.rc362904874@nixpkgs.nixlore.dev>
References: <76494@nixpkgs.nixlore.dev> <76494.rc362904874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76494#discussion_r363029578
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

Thanks, I wasn't aware of `vscode-insiders`.

Does this work at all though? I tried running it with the following `shell.nix`:
```
{ pkgs ? import <nixpkgs> { config.allowUnfree = true; } }:
pkgs.mkShell {
  buildInputs = [
    (pkgs.vscode.override {
      isInsiders = true;
    })
  ];
}
```
but got:
```
$ nix-shell
these derivations will be built:
  /nix/store/0nz6hqdkkmnnj4rv5872w7wpl6dfmyq8-code-insiders.desktop.drv
  /nix/store/3bm496wq8q5wy50yi106swj7yj69bk0n-code-insiders-url-handler.desktop.drv
  /nix/store/3s1w1xh5yihnirwdggk0ypip67bcfcd5-vscode-1.41.0.drv
building '/nix/store/3bm496wq8q5wy50yi106swj7yj69bk0n-code-insiders-url-handler.desktop.drv'...
building '/nix/store/0nz6hqdkkmnnj4rv5872w7wpl6dfmyq8-code-insiders.desktop.drv'...
building '/nix/store/3s1w1xh5yihnirwdggk0ypip67bcfcd5-vscode-1.41.0.drv'...
unpacking sources
unpacking source archive /nix/store/gyps4ls3zrfs1b9rjbln4aq19k7hlll4-VSCode_1.41.0_linux-x64.tar.gz
source root is VSCode-linux-x64
setting SOURCE_DATE_EPOCH to timestamp 1576089152 of file VSCode-linux-x64/resources/app/node_modules.asar
patching sources
glibPreInstallPhase
installing
substitute(): ERROR: file '/nix/store/p3hrd9k8hq3k134ma7vnlw98hj6lg0ma-vscode-1.41.0/lib/vscode/bin/code-insiders' does not exist
builder for '/nix/store/3s1w1xh5yihnirwdggk0ypip67bcfcd5-vscode-1.41.0.drv' failed with exit code 1
error: build of '/nix/store/3s1w1xh5yihnirwdggk0ypip67bcfcd5-vscode-1.41.0.drv' failed
$
```
(this is on nixos-unstable b0bbacb52134a7e731e549f4c0a7a2a39ca6b481)
