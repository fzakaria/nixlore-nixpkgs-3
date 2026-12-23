From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] faugus-launcher: 2.6.6 -> 2.7.0; lazypeon: init at 0.1.1
Date: Wed, 23 Dec 2026 01:26:02 +0000
Message-ID: <606219.rc5026358582@nixpkgs.nixlore.dev>
In-Reply-To: <606219.rc5025949561@nixpkgs.nixlore.dev>
References: <606219@nixpkgs.nixlore.dev> <606219.rc5025949561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606219#discussion_r5026358582
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lazypeon/package.nix b/pkgs/by-name/la/lazypeon/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +      env.CARGO_TARGET_X86_64_PC_WINDOWS_GNULLVM_RUSTFLAGS = "-C target-feature=+crt-static";
> +      pname = "openbnet-gamelogin";
> +      meta = finalAttrs.meta // {
> +        description = "Windows helper that hands a Battle.net login to a game";
> +        mainProgram = "openbnet-gamelogin.exe";
> +        platforms = lib.platforms.windows;
> +      };
> +    };

I was using [comet-gog](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/co/comet-gog/package.nix#L66) as a guide
