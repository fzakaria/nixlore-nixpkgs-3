From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/ohMyZsh: allow multiple derivations in `ZSH_CUSTOM`
Date: Sun, 05 Aug 2018 14:24:57 +0000
Message-ID: <43282.rc207738359@nixpkgs.nixlore.dev>
In-Reply-To: <43282.patch.efc9511c1645@nixpkgs.nixlore.dev>
References: <43282@nixpkgs.nixlore.dev> <43282.patch.efc9511c1645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43282#discussion_r207738359
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/lambda-mod-zsh-theme/default.nix b/pkgs/shells/zsh/lambda-mod-zsh-theme/default.nix
> @@ -10,9 +10,18 @@ stdenv.mkDerivation {
> [...]
>    installPhase = ''
> -    mkdir -p $out/share/themes
> -    cp lambda-mod.zsh-theme $out/share/themes
> +    runHook preInstall
> +
> +    chmod +x lambda-mod.zsh-theme # only executable scripts are found by `patchShebangs`
> +    patchShebangs .
> +    chmod -x lambda-mod.zsh-theme

I think it's okay to let it stay executable, it is executable after all, especially since the shebang was patched.
