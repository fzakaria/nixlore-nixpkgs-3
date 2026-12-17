From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multipath-tools: enable structuredAttrs, add pkgConfigModules/testMetaPkgConfig
Date: Thu, 17 Dec 2026 12:06:36 +0000
Message-ID: <602783.rc4961859096@nixpkgs.nixlore.dev>
In-Reply-To: <602783.rc4954448541@nixpkgs.nixlore.dev>
References: <602783@nixpkgs.nixlore.dev> <602783.rc4954448541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602783#discussion_r4961859096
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

https://github.com/NixOS/nixpkgs/pull/603652
