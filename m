From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscodium: allow using vscode extensions
Date: Thu, 09 Jan 2020 17:20:10 +0000
Message-ID: <76494.rc364864376@nixpkgs.nixlore.dev>
In-Reply-To: <76494.rc362904874@nixpkgs.nixlore.dev>
References: <76494@nixpkgs.nixlore.dev> <76494.rc362904874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76494#discussion_r364864376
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

Aah, gotcha. Pinning the directory it at the `vscodeExtension` side as well as you suggested.

Tested, works as expected with both variations.
