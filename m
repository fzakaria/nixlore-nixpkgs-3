From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/67] `rocmPackages_10`: package set init for 10.0
Date: Thu, 17 Dec 2026 09:25:15 +0000
Message-ID: <598757.rc4959906041@nixpkgs.nixlore.dev>
In-Reply-To: <598757.rc4943968683@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev> <598757.rc4943968683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757#discussion_r4959906041
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217092515.fEvxZuBQET0adN2oADIyduVJ6ygDv69Qt2Te6LJHiJ8@z>

> diff --git a/pkgs/development/rocm-modules/10/rocprim/default.nix b/pkgs/development/rocm-modules/10/rocprim/default.nix
> @@ -48,9 +53,26 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    ];
> +
> +  patches =
> +    lib.optionals buildTests [
> +      # should be removalable during 10.3
> +      (fetchpatch2 {
> +        name = "rocm-libraries pr 14753 - guard int128 for gcc 16";
> +        url = "https://github.com/ROCm/rocm-libraries/commit/2474983bf1b3b928c362b795306896c5354ca443.patch?full_index=1";

Ah, I didn’t know. I see a lot of other patches in nixpkgs having the full_index=1, so sounds good to me.
