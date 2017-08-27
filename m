From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Turn boot.kernelParams into an attribute set
Date: Sun, 27 Aug 2017 21:29:09 +0000
Message-ID: <28593.rc135421753@nixpkgs.nixlore.dev>
In-Reply-To: <28593.rc135407032@nixpkgs.nixlore.dev>
References: <28593@nixpkgs.nixlore.dev> <28593.rc135407032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28593#discussion_r135421753
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/kernel.nix b/nixos/modules/system/boot/kernel.nix
> @@ -54,9 +54,76 @@ in
> [...]
> +        Furthermore, passing init arguments via
> +        <option>boot.kernelParams</option> will cause the arguments to be
> +        sorted, so it's unsuitable if you use an init that depends on the order
> +        of arguments.
> +      '';
> +    };
> +
> +    boot.kernelParamList = mkOption {

I'm using this option in order to make sure the resulting `config` attribute has the same type as the input and also to avoid to introduce another function in`lib`.
