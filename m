From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/67] `rocmPackages_10`: package set init for 10.0
Date: Mon, 07 Dec 2026 23:06:04 +0000
Message-ID: <598757.rc4833377280@nixpkgs.nixlore.dev>
In-Reply-To: <598757.patch.93faf7766d62@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev> <598757.patch.93faf7766d62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757#discussion_r4833377280
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207230604.V2x9oqbKgQUkiwypeUIjo9i9GsrKHbrRa592VeGlbjw@z>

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

```suggestion
        tag = "v${version}";
```
