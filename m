From: "sshisk" <sshisk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginx service: add nested locations support
Date: Fri, 31 May 2019 08:09:08 +0000
Message-ID: <40303.rc289294781@nixpkgs.nixlore.dev>
In-Reply-To: <40303.rc200816292@nixpkgs.nixlore.dev>
References: <40303@nixpkgs.nixlore.dev> <40303.rc200816292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40303#discussion_r289294781
X-GitHub-Login: sshisk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -456,6 +456,12 @@ rec {
> [...]
>      addCheck = elemType: check: elemType // { check = x: elemType.check x && check x; };
>  
> +    # Break documentation recursion in infinitely nested submodules.
> +    hideSubTree = elemType: elemType // {
> +      getSubOptions = prefix: {};
> +      getSubModules = null;
> +    };
> +

This doesn't work. Recursion occurs in manual generation when it tries to generate options description for `locations._name_.locations._name_` etc.
