From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib/modules: Add function to create option alias that respects priority
Date: Sat, 05 Jan 2019 20:15:36 +0000
Message-ID: <53397.rc245487432@nixpkgs.nixlore.dev>
In-Reply-To: <53397.patch.f24e2d0721c9@nixpkgs.nixlore.dev>
References: <53397@nixpkgs.nixlore.dev> <53397.patch.f24e2d0721c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53397#discussion_r245487432
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -690,7 +703,16 @@ rec {
> [...]
> +    inherit from to;
> +    visible = true;
> +    warn = false;
> +    use = id;
> +    withPriority = true;
> +  };
> +
> +  doRename = { from, to, visible, warn, use, withPriority ? false }:

Once this issue is fixed. Open a follow-up issue / PR to evaluate the impact of switching this flag to `true` and replacing `mkAliasAndWrapDefinitions` with the one you are adding.
