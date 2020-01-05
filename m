From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscodium: allow using vscode extensions
Date: Sun, 05 Jan 2020 15:37:07 +0000
Message-ID: <76494.rc363100565@nixpkgs.nixlore.dev>
In-Reply-To: <76494.rc362904874@nixpkgs.nixlore.dev>
References: <76494@nixpkgs.nixlore.dev> <76494.rc362904874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76494#discussion_r363100565
X-GitHub-Login: eadwu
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

When overriding, based on the order of overrides, they propagate throughout the package set, so
```nix
self: super:

{
  vscode = (
    super.vscode.override {
      isInsiders = true;
    }
  ).overrideAttrs (
    _: rec {
      name = "${pname}-${version}";
      pname = "vscode-insiders";
      version = "nightly";

      src = builtins.fetchurl {
        name = "VSCode_latest_linux-x64.tar.gz";
        url = "https://vscode-update.azurewebsites.net/latest/linux-x64/insider";
      };
    }
  );

  vscode-with-extensions = super.vscode-with-extensions.override {
    vscodeExtensions = with super.vscode-extensions; [
      ms-python.python
      ms-vscode.cpptools
      WakaTime.vscode-wakatime
    ] ++ super.vscode-utils.extensionsFromVscodeMarketplace [
       ...
``` 

since `vscode` was overrided before `vscode-with-extensions` the dependency on `vscode` in `vscode-with-extensions` points to the overriden version.

Here's how the files look for me (without this PR)
```
nixpkgs on  develop [$] 
➜ nix build nixpkgs.vscode-with-extensions 

nixpkgs on  develop [$] took 4s 
➜ cat result/bin/code-insiders 
#! /nix/store/j78ycszn9vgn0khl0lcpbd087x2mmr66-bash-4.4-p23/bin/bash -e
exec "/nix/store/ypi2jh6mzy9v5qq46w0pc3f0m9fjjg8g-vscode-insiders-nightly/bin/code-insiders"  --extensions-dir /nix/store/z29gg27qiy42v9ps22mfr5pb1jm5fq69-vscode-insiders-extensions-nightly/share/vscode-insiders/extensions "$@"

nixpkgs on  develop [$] 
➜ l /nix/store/z29gg27qiy42v9ps22mfr5pb1jm5fq69-vscode-insiders-extensions-nightly/share/  
total 0
dr-xr-xr-x 3 root root 0 Dec 31  1969 .
dr-xr-xr-x 3 root root 0 Dec 31  1969 ..
dr-xr-xr-x 3 root root 0 Dec 31  1969 vscode-insiders
```
