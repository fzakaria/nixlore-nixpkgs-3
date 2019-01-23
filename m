From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lua: add withPackages function
Date: Wed, 23 Jan 2019 09:15:08 +0000
Message-ID: <54460.c456726556@nixpkgs.nixlore.dev>
In-Reply-To: <54460@nixpkgs.nixlore.dev>
References: <54460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54460#issuecomment-456726556
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I am running locally the command from ofborg's readme with -vvvvv in order to diagnose the issue  

```
$ curl -o outpaths.nix https://raw.githubusercontent.com/NixOS/ofborg/released/ofborg/src/outpaths.nix
$ GC_INITIAL_HEAP_SIZE=4g nix-env -f ./outpaths.nix -qaP --no-name --out-path --arg checkMeta true -vvvvv > out-paths

```
but it fails with 
```
instantiated 'source' -> '/nix/store/25pdni30v75m9b85dygai4yvw4ydc3h4-source.drv'
processing attribute 'stdenv'
processing attribute 'strictDeps'
processing attribute 'system'
processing attribute 'userHook'
instantiated '9pfs-20150918' -> '/nix/store/4h2sk33qpk3hjap8mkjr0j1nixg0ynr6-9pfs-20150918.drv'
evaluating attribute '__splicedPackages'
error: out of memory
```

@grahamc any idea on how to properly debug what part of the code is responsible for the error (like tracing the name of the function etc.)
