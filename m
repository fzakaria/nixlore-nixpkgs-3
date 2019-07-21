From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document how to iterate on failed Haskell builds
Date: Sun, 21 Jul 2019 03:18:46 +0000
Message-ID: <65210.c513515829@nixpkgs.nixlore.dev>
In-Reply-To: <65210@nixpkgs.nixlore.dev>
References: <65210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65210#issuecomment-513515829
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some things to start with that I just got from @cleverca22 on IRC:

Run `nix-shell on the failed derivation:

```
% nix-shell /nix/store/457k4lfldz4h2w21bfqbf4zlk6id2gzq-example-project-0.1.0.0.drv
phases="compileBuildDriverPhase" genericBuild
```

`eval "$compileBuildDriverPhase"` also works sometimes, but `genericBuild`, as per @cleverca22:

> phases can be both bash functions, or env vars of identical name
> genericBuild deals with choosing which one to run, based on some internal priorities
> and `unpackPhase` will fail to behave correctly if the user DID override it
> https://github.com/NixOS/nixpkgs/blob/a835adc10c/pkgs/stdenv/generic/setup.sh#L1306
> this line of code will either run $curPhase (a bash function by the name in the var), or eval `$curPhase`, (a bash var, named after the contents of a bash var)
