From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add support for `js-unknown-ghcjs` -- for 19.03
Date: Fri, 23 Aug 2019 17:24:19 +0000
Message-ID: <67359.rc317228959@nixpkgs.nixlore.dev>
In-Reply-To: <67359.rc317228064@nixpkgs.nixlore.dev>
References: <67359@nixpkgs.nixlore.dev> <67359.rc317228064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67359#discussion_r317228959
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -204,4 +204,10 @@ rec {
>      libc = "msvcrt"; # This distinguishes the mingw (non posix) toolchain
>      platform = {};
>    };
> +
> +  # Ghcjs
> +  ghcjs = {
> +    config = "js-unknown-none-ghcjs";

I think it's okay to allow this one though. GHCJS is in a pretty unique situation, so there is not that much downside to allowing it on an experimental basis. I would like to get some agreement with @luite and ghcjs maintainers on this though.
