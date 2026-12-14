From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] optee: 4.7.0 -> 4.11.0, add new platforms
Date: Mon, 14 Dec 2026 23:32:27 +0000
Message-ID: <602133.rc4921885209@nixpkgs.nixlore.dev>
In-Reply-To: <602133.patch.ba9e78f4bb2d@nixpkgs.nixlore.dev>
References: <602133@nixpkgs.nixlore.dev> <602133.patch.ba9e78f4bb2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602133#discussion_r4921885209
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214233227.FQkIQpzPk99zxXP0R_oqZjLdoW4SYC348J7asSjdY3Y@z>

> diff --git a/pkgs/misc/optee-os/default.nix b/pkgs/misc/optee-os/default.nix
> @@ -24,18 +26,44 @@ let
> [...]
>  
>      let
> -      inherit (stdenv.hostPlatform) is32bit is64bit;
> +      inherit (stdenv.hostPlatform)
> +        is64bit
> +        isAarch32
> +        isAarch64
> +        isRiscV

Since this PR adds support for RISC-V, it would be nice if https://github.com/NixOS/nixpkgs/blob/master/nixos%2Ftests%2Foptee.nix was updated to cover RISC-V too.

The op-tee test suite looks great, but it's https://github.com/NixOS/nixpkgs/blob/master/nixos%2Ftests%2Foptee.nix that's covering the integration.

I'm not sure if op-tee has a suitable qemu target for RISC-V, however.
