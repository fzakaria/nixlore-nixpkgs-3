From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lab: generate and install zsh completion
Date: Mon, 18 Mar 2019 04:22:48 +0000
Message-ID: <57842.rc266291295@nixpkgs.nixlore.dev>
In-Reply-To: <57842.patch.68ded8b4ec84@nixpkgs.nixlore.dev>
References: <57842@nixpkgs.nixlore.dev> <57842.patch.68ded8b4ec84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57842#discussion_r266291295
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/lab/default.nix b/pkgs/applications/version-management/git-and-tools/lab/default.nix
> @@ -17,6 +17,12 @@ buildGoPackage rec {
>  
>    goDeps = ./deps.nix;
>  
> +  postInstall = ''
> +    mkdir -p $out/share/zsh/site-functions
> +    LAB_CORE_HOST=a LAB_CORE_USER=b LAB_CORE_TOKEN=c \
> +    $out/bin/lab completion zsh > $out/share/zsh/site-functions/_lab

```suggestion
    $bin/bin/lab completion zsh > $bin/share/zsh/site-functions/_lab
```
