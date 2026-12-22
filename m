From: "mael-queau" <mael-queau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pumpkin: Fix misconfigured source version
Date: Tue, 22 Dec 2026 16:29:17 +0000
Message-ID: <604293.rc5020406690@nixpkgs.nixlore.dev>
In-Reply-To: <604293.rc5014129348@nixpkgs.nixlore.dev>
References: <604293@nixpkgs.nixlore.dev> <604293.rc5014129348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604293#discussion_r5020406690
X-GitHub-Login: mael-queau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222162917.H859JUpRRzE-F8S865qH5bUA6E-tKFojIl42bj4XL7M@z>

> diff --git a/pkgs/by-name/pu/pumpkin/package.nix b/pkgs/by-name/pu/pumpkin/package.nix
> @@ -16,41 +33,39 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +    zstd
> +  ];
>  
>    cargoBuildFlags = [
>      "--package"
>      "pumpkin"
>    ];
> -  cargoTestFlags = [

I take back what I said, several tests do fail if `doCheck` is set back to `true`. That is also one of the things I took from their `flake.nix`, but I didn't realize it was in there. I'll try to enable that again and to get it to skip problematic tests. I'm not entirely sure of the usefulness of running Pumpkin's unit and integration test here, but I'll leave that decision up to you while I work on reverting that.
