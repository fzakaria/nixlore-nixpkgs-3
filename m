From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] [wip] codesigning on Darwin
Date: Tue, 10 Apr 2018 02:01:50 +0000
Message-ID: <38624.rc180278954@nixpkgs.nixlore.dev>
In-Reply-To: <38624.rc180263112@nixpkgs.nixlore.dev>
References: <38624@nixpkgs.nixlore.dev> <38624.rc180263112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38624#discussion_r180278954
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/darwin-packages.nix b/pkgs/top-level/darwin-packages.nix
> @@ -57,12 +57,46 @@ in
> [...]
> +    } ''
> +    IDENTITY=${config.keychain.identity}
> +    PASS=${config.keychain.password}
> +    export HOME=$PWD
> +    mkdir -p $PWD/Library/Keychains
> +    cp ${config.keychain.file} $PWD/Library/Keychains
> +    KEYCHAIN=$(basename $PWD/Library/Keychains/*)
> +    security unlock-keychain -p $PASS $KEYCHAIN

So this is definitely a hacky demo - and not ready to be "trusted" by the average Mac user - but I think it can be made to work.

I think this should actually work in a sandbox. There are a few hardcoded places that security will look for "Keychains" but I think it would just skip them if it was in a sandbox. Since we are passing the path here, it should be okay. One question I'm not sure of though is how to get the "substituter" to work with different signatures, identities, etc.

I'm not sure if we can get much out of doing this in Nix. The binary caches already have signatures so that means that everything in the Nix store should already be "trusted" by the user- at least as much as you trust Nixpkgs. "Codesigning" in Nixpkgs is really just for Gatekeeper and other macOS stuff. Putting it all in Nixpkgs is definitely hacky but I think it's actually the best way to go.
