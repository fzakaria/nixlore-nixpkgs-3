From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] [wip] codesigning on Darwin
Date: Mon, 09 Apr 2018 23:51:57 +0000
Message-ID: <38624.rc180263112@nixpkgs.nixlore.dev>
In-Reply-To: <38624.patch.16ccc784d58e@nixpkgs.nixlore.dev>
References: <38624@nixpkgs.nixlore.dev> <38624.patch.16ccc784d58e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38624#discussion_r180263112
X-GitHub-Login: copumpkin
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

I think I'm in the same camp as @LnL7 that the core signing logic makes more sense to build into Nix (sort of like how signed binary caches work). But if for some reason we decide to keep it this way, do you have any idea how keychain access interacts with the sandbox?
