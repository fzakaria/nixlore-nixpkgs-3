From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multipath-tools: enable structuredAttrs, add pkgConfigModules/testMetaPkgConfig
Date: Thu, 17 Dec 2026 11:07:14 +0000
Message-ID: <602783.rc4961163426@nixpkgs.nixlore.dev>
In-Reply-To: <602783.rc4954448541@nixpkgs.nixlore.dev>
References: <602783@nixpkgs.nixlore.dev> <602783.rc4954448541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602783#discussion_r4961163426
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/multipath-tools/package.nix b/pkgs/by-name/mu/multipath-tools/package.nix
> @@ -71,10 +72,15 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    doInstallCheck = true;
>  
> +  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;

Yeah, `libdmmp` is a separate library inside the package which carries its own version.
In general I'm not sure what to do about those (apart from leaving `versionCheck` implicitly `false`); it would be nice if we could have a list of module/version pairs if necessary. Setting `version` directly seems a bit misleading when it's about `.pc` files for something other than the main package (and they could in theory have different versions between them).
