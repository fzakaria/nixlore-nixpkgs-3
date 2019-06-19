From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscodium: Symlink backwards-compabible `vscodium` executable
Date: Wed, 19 Jun 2019 18:44:24 +0000
Message-ID: <63522.rc295454493@nixpkgs.nixlore.dev>
In-Reply-To: <63522.patch.693480a64d8c@nixpkgs.nixlore.dev>
References: <63522@nixpkgs.nixlore.dev> <63522.patch.693480a64d8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63522#discussion_r295454493
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
> @@ -92,6 +93,8 @@ in
>          # Override the previously determined VSCODE_PATH with the one we know to be correct
>          sed -i "/ELECTRON=/iVSCODE_PATH='$out/lib/vscode'" $out/bin/${executableName}
>          grep -q "VSCODE_PATH='$out/lib/vscode'" $out/bin/${executableName} # check if sed succeeded
> +
> +        ${postInstall}

Instead of putting this in `installPhase`, put it as an attribute within the derivation while replacing `${postInstall}` with `runHook postInstall`.

```
stdenv.mkDerivation {
  ...
  inherit postInstall;
  ...
  installPhase = ''
    runHook preInstall
    ...
    runHook postInstall
  '';
}
```
