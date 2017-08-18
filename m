From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/usbguard: create package and module
Date: Fri, 18 Aug 2017 21:13:19 +0000
Message-ID: <28363.rc134056795@nixpkgs.nixlore.dev>
In-Reply-To: <28363.patch.b7709c87ad39@nixpkgs.nixlore.dev>
References: <28363@nixpkgs.nixlore.dev> <28363.patch.b7709c87ad39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28363#discussion_r134056795
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/usbguard/default.nix b/pkgs/os-specific/linux/usbguard/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +}:
> +
> +with stdenv.lib;
> +let
> +  xor = a: b: (a || b) && (!(a && b));
> +in
> +
> +assert xor (libgcrypt != null) (libsodium != null);

We have the `->` operator for that:

```
assert libgcrypt != null -> libsodium == null;
```
