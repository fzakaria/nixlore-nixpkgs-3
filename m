From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dux-edit: init at 2.2.1
Date: Sat, 19 Dec 2026 20:52:25 +0000
Message-ID: <604582.rc4989881628@nixpkgs.nixlore.dev>
In-Reply-To: <604582.rc4989689290@nixpkgs.nixlore.dev>
References: <604582@nixpkgs.nixlore.dev> <604582.rc4989689290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604582#discussion_r4989881628
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219205225.sRscRiSvY5rWhHWXotek-62_1AnEPOICxNkp7SzYmFI@z>

> diff --git a/nixos/modules/programs/dux-edit.nix b/nixos/modules/programs/dux-edit.nix
> @@ -0,0 +1,76 @@
> [...]
> +        {
> +          DuxForge.src = pkgs.fetchFromGitHub {
> +            owner = "duxlabs-dev";
> +            repo = "dux-plugins";
> +            rev = "8721d2b15303006a670d24ea4f92d50bf601260c";
> +            hash = "sha256-Dt9dlYWm8hUNk3sjxQwHkD8UAAuJ5HXRviXrUtyhgW4=";
> +          } + "/DuxForge";
> +        }

I did use an LLM to assist me (which now I am noticing I did not disclose), but I tried to model it as closely as possible to the current plugin implementation there is for `dux-shell`. While I agree that it is not the ideal plugin implementation, this should probably be changed in a separate PR, not related to this one. I see 2 options now:

1. Either I remove the module for now for `dux-edit` and then I create the module in a separate PR which also redesigns the whole plugin system, both for `dux-shell` and for `dux-edit`.
2. I leave this module for now, and then I fix it after.

I think personally I would pick option 1, option 2 just seems messy, let me know if you agree with this.
