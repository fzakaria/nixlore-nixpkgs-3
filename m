From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-26.11] repath-studio: 0.4.29 -> 0.4.31
Date: Wed, 16 Dec 2026 06:11:55 +0000
Message-ID: <602965.rc4941571127@nixpkgs.nixlore.dev>
In-Reply-To: <602965.patch.6b47eb7a2507@nixpkgs.nixlore.dev>
References: <602965@nixpkgs.nixlore.dev> <602965.patch.6b47eb7a2507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602965#discussion_r4941571127
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/repath-studio/package.nix b/pkgs/by-name/re/repath-studio/package.nix
> @@ -272,7 +258,44 @@ buildNpmPackage (finalAttrs: {
>  
>      updateScript = ./update.sh;
>      inherit jediSrc parsoSrc;
> -    tests = { inherit (nixosTests) repath-studio; };
> +    # chromium is unavailable on Darwin, and firefox/electron cannot run in the macOS nix sandbox
> +    ${if stdenv.hostPlatform.isLinux then "tests" else null} = {

I haven't reviewed the original PR, but I made a similar comment in the past: I think using `optionalAttrs` would have been better here, both for readability and because there is no real performance benefit to using `if` here.

Also, even though the [code convention](https://github.com/NixOS/nixpkgs/blob/dab4bb3309c761dbe4c8fec6626053983fe8159c/CONTRIBUTING.md#syntax) doesn't mention anything regarding attrs, it prefers `optionals` for lists, and I personally think it should extend to attrs as well.
