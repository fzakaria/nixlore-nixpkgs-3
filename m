From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/67] `rocmPackages_10`: package set init for 10.0
Date: Tue, 08 Dec 2026 10:02:47 +0000
Message-ID: <598757.rc4839015604@nixpkgs.nixlore.dev>
In-Reply-To: <598757.rc4826095643@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev> <598757.rc4826095643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757#discussion_r4839015604
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208100247.H7qWf9xewn7WtKRZpmk8NSTbrXqviWx65gAKh2gbZyE@z>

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

Rolling back: `opencl-cts` works across both with an update. Frugally-deep fails later (either 10.1/10.2). 

Adding and update to `opencl-cts` and dropping this override.
