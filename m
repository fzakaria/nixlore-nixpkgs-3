From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/67] `rocmPackages_10`: package set init for 10.0
Date: Tue, 08 Dec 2026 04:16:47 +0000
Message-ID: <598757.rc4835867503@nixpkgs.nixlore.dev>
In-Reply-To: <598757.rc4833377280@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev> <598757.rc4833377280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757#discussion_r4835867503
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208041647.1x6qoZBvcnthDCUA7peC5gAwcO1yobNeiTOFclPvBBk@z>

> diff --git a/pkgs/development/rocm-modules/10/clr/test-opencl-cts.nix b/pkgs/development/rocm-modules/10/clr/test-opencl-cts.nix
> @@ -15,7 +16,19 @@ makeImpureTest {
> [...]
> +    opencl-cts.overrideAttrs
> +    (old: rec {
> +      version = "2026-10-21-00";
> +
> +      src = fetchFromGitHub {
> +        owner = "KhronosGroup";
> +        repo = "OpenCL-CTS";
> +        rev = "v${version}";

Or not, the package on master does not build :|
