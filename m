From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/67] `rocmPackages_10`: package set init for 10.0
Date: Mon, 07 Dec 2026 13:36:06 +0000
Message-ID: <598757.rc4826095643@nixpkgs.nixlore.dev>
In-Reply-To: <598757.patch.93faf7766d62@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev> <598757.patch.93faf7766d62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757#discussion_r4826095643
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207133606.6MPpmvYTDFLGAMZHdk0dD5nJQffWqzl3dC-OxNiOuto@z>

> diff --git a/pkgs/development/rocm-modules/10/clr/test-opencl-cts.nix b/pkgs/development/rocm-modules/10/clr/test-opencl-cts.nix
> @@ -15,7 +16,19 @@ makeImpureTest {
>      "/dev/kfd"
>    ];
>  
> -  nativeBuildInputs = [ opencl-cts ];
> +  nativeBuildInputs = [
> +    opencl-cts.overrideAttrs
> +    (old: rec {
> +      version = "2026-10-21-00";

Does the one in nixpkgs not work? Please add a comment why this is patched.
