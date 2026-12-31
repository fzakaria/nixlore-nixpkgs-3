From: "Diax170" <Diax170@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] scroll: init at 1.12.22
Date: Thu, 31 Dec 2026 10:45:35 +0000
Message-ID: <544657.rc5108408005@nixpkgs.nixlore.dev>
In-Reply-To: <544657.rc5102598961@nixpkgs.nixlore.dev>
References: <544657@nixpkgs.nixlore.dev> <544657.rc5102598961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544657#discussion_r5108408005
X-GitHub-Login: Diax170
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231104535.J8d2YoxxVKirQns8-s0M0_nYM4JT7zcJfQ3zqdgvpek@z>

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

Okay, so if the problem is in `scroll-unwrapped` using `overrideAttrs` then why are you opening a discussion under `scroll`? I've already said I'll fix `scroll-unwrapped`
