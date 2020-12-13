From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sources: Add explicitSource
Date: Sun, 13 Dec 2020 22:27:15 +0000
Message-ID: <56985.rc542019953@nixpkgs.nixlore.dev>
In-Reply-To: <56985.rc263136455@nixpkgs.nixlore.dev>
References: <56985@nixpkgs.nixlore.dev> <56985.rc263136455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56985#discussion_r542019953
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/sources.nix b/lib/sources.nix
> @@ -101,4 +101,201 @@ rec {
> [...]
> +  explicitFilterSource = name: topPath: filterArgs:
> +    builtins.path {
> +      # The `-src` suffix makes it easy to distinguish source store paths
> +      # from built output store paths in the nix store.
> +      #
> +      # Requiring an explicit name prevents the basename of the directory
> +      # making it into the store path when `./.` is used, thus preventing
> +      # impure builds in situations where ./. is a directory with random

OK; I think it's very useful to have good names in `nix-store -qR` or to identify slow downloads, but given that it being optional seems to be popular, so I will change it accordingly.

Luckily `fetchpatch` users have started to use `name` more aggressively; hopefully it will also be the case here.
