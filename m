From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add support for `js-unknown-ghcjs` -- for 19.03
Date: Fri, 23 Aug 2019 17:32:40 +0000
Message-ID: <67359.rc317231857@nixpkgs.nixlore.dev>
In-Reply-To: <67359.rc317228064@nixpkgs.nixlore.dev>
References: <67359@nixpkgs.nixlore.dev> <67359.rc317228064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67359#discussion_r317231857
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

I would suggest using ```js-unknown-ghcjs``` though. ```none-ghcjs``` doesn't really make sense. The "environment" is supposed to qualify the "os", but that doesn't make sense when your os is none. For instance try this:

```
$ ./config.sub asmjs-unknown-none-ghcjs
Invalid configuration `asmjs-unknown-none-ghcjs': system `none-ghcjs' not recognized
```

vs.

```
$ ./config.sub asmjs-unknown-ghcjs
Invalid configuration `asmjs-unknown-ghcjs': system `ghcjs' not recognized
```
