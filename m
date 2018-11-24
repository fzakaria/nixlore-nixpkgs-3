From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] echoip: Init at unstable-2018-11-20
Date: Sat, 24 Nov 2018 00:24:49 +0000
Message-ID: <50965.c441332557@nixpkgs.nixlore.dev>
In-Reply-To: <50965@nixpkgs.nixlore.dev>
References: <50965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50965#issuecomment-441332557
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The project uses go modules - I did not find an automated solution to convert the go module files into deps.nix, so I first converted it to use dep, then used to dep2nix to generate the deps.nix.
Still had to do some manual tweaking to make it build, however, as golang.org/x/sys was not included in deps.nix by some reason.

To be fair that sounds kind of scary :smile: 
I'm not sure if anything is being done for the new go modules stuff.

Tried to build it and got
```
fixed-output derivation produced path '/nix/store/ll9hiknw3w3n4l3l0in3fff0p52wmraq-geoip2-golang-7118115' with sha256 hash '0d3kykb1xqh4a1qkpsbl7bbk1pcffshj2dvp5b3xrhyvxfs2cdxs' instead of the expected hash '0zpgpz577rghvgis6ji9l99pq87z5izbgzmnbyn3dy533bayrgpw'
```

So I think one of the hashes in the `deps.nix` is wrong.
