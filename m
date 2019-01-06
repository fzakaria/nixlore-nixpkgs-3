From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib/modules: Add function to create option alias that respects priority
Date: Sun, 06 Jan 2019 08:49:41 +0000
Message-ID: <53397.rc245500025@nixpkgs.nixlore.dev>
In-Reply-To: <53397.rc245487432@nixpkgs.nixlore.dev>
References: <53397@nixpkgs.nixlore.dev> <53397.rc245487432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53397#discussion_r245500025
X-GitHub-Login: cdepillabout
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

Will do.
