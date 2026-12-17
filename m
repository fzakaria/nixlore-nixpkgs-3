From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/67] `rocmPackages_10`: package set init for 10.0
Date: Thu, 17 Dec 2026 03:27:09 +0000
Message-ID: <598757.rc4956804259@nixpkgs.nixlore.dev>
In-Reply-To: <598757.rc4943968683@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev> <598757.rc4943968683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757#discussion_r4956804259
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217032709.4KW-tA530qS4ZqVfhY-ULwxmDtt8Jmw7o3bRpFThPaE@z>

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

From my understanding it's necessary to keep github from 'changing' the patch when it figures the internal hash references need to be longer to be unambiguous. Is that old news?
