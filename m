From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Initial WebAssembly/WASI cross-compilation support
Date: Sat, 02 Mar 2019 21:38:11 +0000
Message-ID: <56555.rc261843137@nixpkgs.nixlore.dev>
In-Reply-To: <56555.patch.9abff4af4f07@nixpkgs.nixlore.dev>
References: <56555@nixpkgs.nixlore.dev> <56555.patch.9abff4af4f07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56555#discussion_r261843137
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
> @@ -335,6 +340,8 @@ rec {
>    mkSkeletonFromList = l: {
>      "1" = if elemAt l 0 == "avr"
>        then { cpu = elemAt l 0; kernel = "none"; abi = "unknown"; }
> +      else if elemAt l 0 == "wasm32" || elemAt l 0 == "wasm64"
> +        then { cpu = elemAt l 0; vendor = "unknown"; kernel = "wasm"; abi = "wasm"; }

The "wasm" kernel is probably incorrect... Not sure how else to get it work though
