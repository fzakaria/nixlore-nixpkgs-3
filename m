From: "Diax170" <Diax170@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] scroll: init at 1.12.22
Date: Sat, 26 Dec 2026 09:57:43 +0000
Message-ID: <544657.rc5059945112@nixpkgs.nixlore.dev>
In-Reply-To: <544657.rc5056887900@nixpkgs.nixlore.dev>
References: <544657@nixpkgs.nixlore.dev> <544657.rc5056887900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544657#discussion_r5059945112
X-GitHub-Login: Diax170
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scroll/package.nix b/pkgs/by-name/sc/scroll/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  withBaseWrapper ? true,
> +  extraSessionCommands ? "",
> +  withGtkWrapper ? false,
> +  extraOptions ? [ ], # E.g.: [ "--verbose" ]
> +  # Used by the NixOS module:
> +  isNixOS ? false,
> +
> +  enableXWayland ? true,

Thanks for catching that

> wlroots| Message: Install "xcb-ewmh" or pass "-Dxwayland=disabled".

The fix looks simple enough
