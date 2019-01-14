From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] programs/nano: Generate nanorc if `syntaxHighlight` enabled
Date: Mon, 14 Jan 2019 22:30:46 +0000
Message-ID: <53968.rc247684621@nixpkgs.nixlore.dev>
In-Reply-To: <53968.rc247682120@nixpkgs.nixlore.dev>
References: <53968@nixpkgs.nixlore.dev> <53968.rc247682120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53968#discussion_r247684621
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nano.nix b/nixos/modules/programs/nano.nix
> @@ -2,6 +2,7 @@
>  
>  let
>    cfg = config.programs.nano;
> +  LF = "\n"

`nox-review` shouldn't be needed here: it's only needed if you modify a package expression as it rebuilds all packages depending on the altered package.
