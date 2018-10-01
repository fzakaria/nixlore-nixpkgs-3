From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adapta-gtk-theme: 3.94.0.132 -> 3.95.0.1
Date: Mon, 01 Oct 2018 19:31:09 +0000
Message-ID: <47610.rc221728857@nixpkgs.nixlore.dev>
In-Reply-To: <47610.patch.44fd8cc5be35@nixpkgs.nixlore.dev>
References: <47610@nixpkgs.nixlore.dev> <47610.patch.44fd8cc5be35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47610#discussion_r221728857
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/themes/adapta/default.nix b/pkgs/misc/themes/adapta/default.nix
> @@ -1,14 +1,63 @@
> [...]
> +  withSuggestionColor ? null
> +
> +, # Tertiary color for 'destructive' buttons (Default: #F44336 = Red500)
> +  withDestructionColor ? null
> +}:
> +
> +let
> +  enableFlag = flag: en: stdenv.lib.optional en "--enable-${flag}";

Why not

```nix
enableFlag = flag: en: if en then "--enable-${flag}" else "--disable-"${flag}"
```
?

I'm pretty sure I've seen that pattern before, maybe its already in lib somewhere. Otherwise maybe it should be.
