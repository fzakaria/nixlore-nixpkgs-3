From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] [wip] codesigning on Darwin
Date: Tue, 10 Apr 2018 07:01:30 +0000
Message-ID: <38624.rc180314408@nixpkgs.nixlore.dev>
In-Reply-To: <38624.rc180263112@nixpkgs.nixlore.dev>
References: <38624@nixpkgs.nixlore.dev> <38624.rc180263112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38624#discussion_r180314408
X-GitHub-Login: LnL7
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

I'm not sure, doesn't giving access to the keychain in a multi-user install mean that the signing key is essentially public. If that's the case it could be used to sign any arbitrary binary, what does it mean to trust the key then?

This would still be true for hydra builds, even if this is implemented in nix. Except that it's guaranteed to be done by the hydra infrastructure.
