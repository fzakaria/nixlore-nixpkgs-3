From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] gawkextlib: init at unstable
Date: Mon, 02 Dec 2019 03:36:46 +0000
Message-ID: <51721.rc352409038@nixpkgs.nixlore.dev>
In-Reply-To: <51721.rc352399444@nixpkgs.nixlore.dev>
References: <51721@nixpkgs.nixlore.dev> <51721.rc352399444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51721#discussion_r352409038
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/gawk/gawkextlib.nix b/pkgs/tools/text/gawk/gawkextlib.nix
> @@ -0,0 +1,97 @@
> [...]
> +        mkdir -p $out/lib
> +        cp ./.libs/* $out/lib
> +        runHook postInstall
> +      '';
> +
> +      # Needed for some tests
> +      preCheck = ''
> +        AWKLIBPATH=${gawk}/lib/gawk

Added the `${gawk}/lib/gawk` piece to a the gawkextlib setupHook only. This means it is inherited by the actual extensions and enables the use of
```
nix-shell -I nixpkgs=. --pure -p gawk -p gawkextlib.json
```
without breaking things like time.so and filefuncs.so (these come with gawk itself).

This made a lot of other things much simpler at the cost of two separate setupHooks.
