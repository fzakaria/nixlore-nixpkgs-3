From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Turn boot.kernelParams into an attribute set
Date: Mon, 28 Aug 2017 11:21:05 +0000
Message-ID: <28593.rc135499935@nixpkgs.nixlore.dev>
In-Reply-To: <28593.rc135407142@nixpkgs.nixlore.dev>
References: <28593@nixpkgs.nixlore.dev> <28593.rc135407142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28593#discussion_r135499935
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

By default it is, but for example to build for embedded systems, it might make sense to change it. An example of this is in the [VirtualBox tests](https://github.com/NixOS/nixpkgs/blob/49b17a81270535179458050ff648064edf87be0f/nixos/tests/virtualbox.nix#L40-L44) which changes init to avoid running a full system during software virtualization (which already is slow as hell).
