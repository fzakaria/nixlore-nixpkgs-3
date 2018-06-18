From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC] linux: translate config to structured config
Date: Mon, 18 Jun 2018 09:25:59 +0000
Message-ID: <41393.rc196014692@nixpkgs.nixlore.dev>
In-Reply-To: <41393.patch.727a3513b567@nixpkgs.nixlore.dev>
References: <41393@nixpkgs.nixlore.dev> <41393.patch.727a3513b567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41393#discussion_r196014692
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/kernel.nix b/lib/kernel.nix
> @@ -0,0 +1,62 @@
> [...]
> +    else if substring 0 2 val == "0x" then val
> +    else "\"${val}\"";
> +
> +  # Borrowed from copumpkin https://github.com/NixOS/nixpkgs/pull/12158
> +  # returns a string, expr should be an attribute set
> +  # generateNixKConf = exprs:
> +  #   generateNixKConfAdvanced exprs null;
> +

todo remove
