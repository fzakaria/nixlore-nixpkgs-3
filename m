From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adapta-gtk-theme: 3.94.0.132 -> 3.95.0.1
Date: Mon, 01 Oct 2018 20:32:43 +0000
Message-ID: <47610.rc221747025@nixpkgs.nixlore.dev>
In-Reply-To: <47610.rc221728857@nixpkgs.nixlore.dev>
References: <47610@nixpkgs.nixlore.dev> <47610.rc221728857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47610#discussion_r221747025
X-GitHub-Login: tadfisher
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

Ah, yes. I'll fix.

https://github.com/NixOS/nixpkgs/blob/master/lib/strings.nix#L424
