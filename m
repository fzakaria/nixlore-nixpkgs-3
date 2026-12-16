From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-26.11] repath-studio: 0.4.29 -> 0.4.31
Date: Wed, 16 Dec 2026 06:30:33 +0000
Message-ID: <602965.rc4941716282@nixpkgs.nixlore.dev>
In-Reply-To: <602965.rc4941571127@nixpkgs.nixlore.dev>
References: <602965@nixpkgs.nixlore.dev> <602965.rc4941571127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602965#discussion_r4941716282
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216063033.9GsEmwPGvBJyimzs8wv4qppL1059qbgFdYREwlrjBeI@z>

> diff --git a/pkgs/by-name/re/repath-studio/package.nix b/pkgs/by-name/re/repath-studio/package.nix
> @@ -272,7 +258,44 @@ buildNpmPackage (finalAttrs: {
>  
>      updateScript = ./update.sh;
>      inherit jediSrc parsoSrc;
> -    tests = { inherit (nixosTests) repath-studio; };
> +    # chromium is unavailable on Darwin, and firefox/electron cannot run in the macOS nix sandbox
> +    ${if stdenv.hostPlatform.isLinux then "tests" else null} = {

I think readability wise adding a, `lib.optionalAttr` improves it immediately https://github.com/NixOS/nixpkgs/blob/dab4bb3309c761dbe4c8fec6626053983fe8159c/nixos/modules/misc/version.nix#L36

As for performance benefits, merging attrsets using `//` did get performance improvements in newer nix versions. I still think it's just a matter of personal preference whether to use this or optionalAttrs. 

In practice I've found that this if else is more useful than optionalAttrs for most things https://github.com/NixOS/nixpkgs/pull/586685#issuecomment-6796407665
