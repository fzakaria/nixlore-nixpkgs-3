From: "Diax170" <Diax170@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] scroll: init at 1.12.22
Date: Sat, 26 Dec 2026 15:41:03 +0000
Message-ID: <544657.rc5061403591@nixpkgs.nixlore.dev>
In-Reply-To: <544657.rc5056912065@nixpkgs.nixlore.dev>
References: <544657@nixpkgs.nixlore.dev> <544657.rc5056912065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544657#discussion_r5061403591
X-GitHub-Login: Diax170
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scroll-unwrapped/package.nix b/pkgs/by-name/sc/scroll-unwrapped/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +    src = fetchFromGitHub {
> +      owner = "dawsers";
> +      repo = "scroll";
> +      rev = finalAttrs.version;
> +      hash = "sha256-nG49it/WSl0q1j8EjB9g16xFbGuJziTtx8/G61GdPik=";
> +    };
> +
> +    patches = [ ];

Okay, I ported the patches. I also tested builds with `enableXWayland = false` and `isNixOS = true` and both succeeded. You can re-review now
