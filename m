From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Turn boot.kernelParams into an attribute set
Date: Sun, 27 Aug 2017 21:31:18 +0000
Message-ID: <28593.rc135421796@nixpkgs.nixlore.dev>
In-Reply-To: <28593.rc135407142@nixpkgs.nixlore.dev>
References: <28593@nixpkgs.nixlore.dev> <28593.rc135407142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28593#discussion_r135421796
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/kernel.nix b/nixos/modules/system/boot/kernel.nix
> @@ -54,9 +54,76 @@ in
> [...]
> +        You could directly use <option>boot.kernelParams</option> to do the
> +        same thing, but if there are collisions with existing kernel parameters
> +        it's very likely that the init argument is silently ignored.
> +
> +        Furthermore, passing init arguments via
> +        <option>boot.kernelParams</option> will cause the arguments to be
> +        sorted, so it's unsuitable if you use an init that depends on the order
> +        of arguments.

There aren't, but init could also be a shell script and/or basically anything, if you want to pass `$1` to such a shell script it will be difficult if the value is sorted.
