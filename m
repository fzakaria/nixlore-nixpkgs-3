From: "workflow" <workflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: scylladb don't compile on nixos
Date: Sun, 06 Oct 2019 11:53:14 +0000
Message-ID: <70049.c538739609@nixpkgs.nixlore.dev>
In-Reply-To: <70049@nixpkgs.nixlore.dev>
References: <70049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70049#issuecomment-538739609
X-GitHub-Login: workflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `scylladb` seems to be broken in more than one way. I get (also on `nixos-unstable`)
> 
> ```
> ...
> @nix { "action": "setPhase", "phase": "buildPhase" }
> building
> build flags: -j4 -l4
> [1/577] SWAGGER build/release/gen/api/api-doc/storage_service.json.hh
> FAILED: build/release/gen/api/api-doc/storage_service.json.hh
> seastar/json/json2code.py -f api/api-doc/storage_service.json -o build/release/gen/api/api-doc/storage_service.json.hh
> /bin/sh: seastar/json/json2code.py: not found
> [2/577] SWAGGER build/release/gen/api/api-doc/lsa.json.hh
> FAILED: build/release/gen/api/api-doc/lsa.json.hh
> seastar/json/json2code.py -f api/api-doc/lsa.json -o build/release/gen/api/api-doc/lsa.json.hh
> /bin/sh: seastar/json/json2code.py: not found
> [3/577] SWAGGER build/release/gen/api/api-doc/commitlog.json.hh
> FAILED: build/release/gen/api/api-doc/commitlog.json.hh
> seastar/json/json2code.py -f api/api-doc/commitlog.json -o build/release/gen/api/api-doc/commitlog.json.hh
> /bin/sh: seastar/json/json2code.py: not found
> [4/577] SWAGGER build/release/gen/api/api-doc/gossiper.json.hh
> FAILED: build/release/gen/api/api-doc/gossiper.json.hh
> seastar/json/json2code.py -f api/api-doc/gossiper.json -o build/release/gen/api/api-doc/gossiper.json.hh
> /bin/sh: seastar/json/json2code.py: not found
> ninja: build stopped: subcommand failed.
> ```
> 
> Pinging maintainer: @workflow

Not able to reproduce this one yet @erictapen
