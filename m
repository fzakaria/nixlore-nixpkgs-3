From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adding new package: pyre-check (untested)
Date: Sun, 20 May 2018 16:09:29 +0000
Message-ID: <40809.rc189463354@nixpkgs.nixlore.dev>
In-Reply-To: <40809.patch.90b135dd947b@nixpkgs.nixlore.dev>
References: <40809@nixpkgs.nixlore.dev> <40809.patch.90b135dd947b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40809#discussion_r189463354
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pyre-check/default.nix b/pkgs/development/tools/pyre-check/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  };
> +
> +  buildInputs = [ ocaml makeWrapper ];
> +
> +  buildPhase = ''
> +    ./scripts/setup.sh --local
> +    make
> +  '';

Generally, we prefer to let the default `buildPhase` do its thing, since it will handle various debugging/parallelization flags, etc.  When we want it to do something non-standard, we do something like this:

```
preBuild = ''
  ./scripts/setup.sh --local  
'';
```
(the default buildPhase will call make for you).  Though in this case it's probably more appropriate to put this as a `preConfigure` hook instead.
