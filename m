From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos: initrd/luks: allow to reuse passphrases, cleanup
Date: Sun, 05 Aug 2018 00:18:15 +0000
Message-ID: <29441.rc207722418@nixpkgs.nixlore.dev>
In-Reply-To: <29441.patch.dc653449c541@nixpkgs.nixlore.dev>
References: <29441@nixpkgs.nixlore.dev> <29441.patch.dc653449c541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29441#discussion_r207722418
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
> @@ -243,6 +243,11 @@ let
>  
>      isExecutable = true;
>  
> +    postInstall = ''
> +      echo checking syntax
> +      ${pkgs.bash}/bin/sh -n $target

It probably should be checking with the shell it's going to use, even if just for complete correctness sake.

https://github.com/oxij/nixpkgs/blob/175a38a71f64a1d13f93a84b823bf2186b645b21/nixos/modules/system/boot/stage-1.nix#L241-L243
