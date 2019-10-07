From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] zsh-history: init at unstable-2019-08-29
Date: Mon, 07 Oct 2019 18:58:20 +0000
Message-ID: <67670.rc332183741@nixpkgs.nixlore.dev>
In-Reply-To: <67670.rc329301786@nixpkgs.nixlore.dev>
References: <67670@nixpkgs.nixlore.dev> <67670.rc329301786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67670#discussion_r332183741
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/zsh-history/default.nix b/pkgs/shells/zsh/zsh-history/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  postInstall = ''
> +    install -d $out/share
> +    cp -r $NIX_BUILD_TOP/go/src/${goPackagePath}/misc/* $out/share
> +    cp -r $out/share/zsh/completions $out/share/zsh/site-functions
> +  '';
> +
> +  meta = {
> +    description = "A CLI to provide enhanced history for your shell";

@kampka, this is under `shells/zsh` so I'd assume immediately that zsh is only supported. If there's outstanding issues with other shells they're probably not supported, or supported well.

```suggestion
    description = "A CLI to provide enhanced history for your ZSH shell";
```
