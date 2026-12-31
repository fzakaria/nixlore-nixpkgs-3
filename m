From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] scroll: init at 1.12.22
Date: Thu, 31 Dec 2026 10:26:35 +0000
Message-ID: <544657.rc5108282592@nixpkgs.nixlore.dev>
In-Reply-To: <544657.rc5102598961@nixpkgs.nixlore.dev>
References: <544657@nixpkgs.nixlore.dev> <544657.rc5102598961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544657#discussion_r5108282592
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scroll/package.nix b/pkgs/by-name/sc/scroll/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    enableXWayland
> +    dbusSupport
> +    ;
> +}).overrideAttrs
> +  {
> +    __structuredAttrs = true;
> +    strictDeps = true;
> +  }

I've no problem with 
```nix
__structuredAttrs = true;
strictDeps = true;
```
That's the ok part. You've to do this. What isn't ok is that you're importing from another derivation through `overrideAttrs` to declare a new one. Furthermore, I would consider `swayfx` to be a completely different kind of case. `swayfx` is built upon `swayfx-unwrapped`, which is a perfectly standard derivation. Moreover, this override simply replaces one variable—`sway-unwrapped`—with [`swayfx-unwrapped`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/sw/swayfx-unwrapped/package.nix). That is truly something else entirely. Besides, I would also describe it as being rather sloppily thrown together. From a legal perspective, you’re welcome to try and justify your approach however you like. But `nixpkgs` isn’t maintained by lawyers; it’s maintained by developers. And from a view of a developer, you're overusing `overrideAttrs` in this case.
