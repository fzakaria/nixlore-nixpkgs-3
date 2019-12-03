From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] command-not-found: drop perl dependency
Date: Tue, 03 Dec 2019 12:14:10 +0000
Message-ID: <74789.rc353143527@nixpkgs.nixlore.dev>
In-Reply-To: <74789.patch.2ccb9f5cb5ae@nixpkgs.nixlore.dev>
References: <74789@nixpkgs.nixlore.dev> <74789.patch.2ccb9f5cb5ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74789#discussion_r353143527
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/command-not-found/src/command-not-found.cpp b/nixos/modules/programs/command-not-found/src/command-not-found.cpp
> @@ -0,0 +1,141 @@
> [...]
> +
> +#ifndef DB_PATH
> +#error "DB_PATH not defined"
> +#endif
> +
> +#ifndef NIX_SYSTEM
> +#error "NIX_SYSTEM not defined"
> +#endif

These are unnecessary, compilation will fail anyway if they're not defined.
