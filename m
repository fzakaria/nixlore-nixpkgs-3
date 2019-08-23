From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add support for `js-unknown-ghcjs` -- for 19.03
Date: Fri, 23 Aug 2019 17:21:33 +0000
Message-ID: <67359.rc317228064@nixpkgs.nixlore.dev>
In-Reply-To: <67359.patch.446f8c851d59@nixpkgs.nixlore.dev>
References: <67359@nixpkgs.nixlore.dev> <67359.patch.446f8c851d59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67359#discussion_r317228064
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

I'm not sure about this. While I agree that we need better cross-compilation support for ghcjs, "js-unknown-none-ghcjs" is not a widely agreed upon name. [Searching for js-unknown-none-ghcjs](https://www.google.com/search?q=js-unknown-none-ghcjs) only gives me #65589. I was going to recommend using "asmjs-unknown-emscripten" which is used by Rust as well, but then realized that GHCJS is not technically asmjs. In addition, we have no C compiler that is compatible with GHCJS, so things like bootstrapping are not well defined.
