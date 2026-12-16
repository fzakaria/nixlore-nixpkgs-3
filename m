From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multipath-tools: enable structuredAttrs, add pkgConfigModules/testMetaPkgConfig
Date: Wed, 16 Dec 2026 22:50:59 +0000
Message-ID: <602783.rc4954448541@nixpkgs.nixlore.dev>
In-Reply-To: <602783.patch.0fd15e82b04d@nixpkgs.nixlore.dev>
References: <602783@nixpkgs.nixlore.dev> <602783.patch.0fd15e82b04d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602783#discussion_r4954448541
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216225059.4-CQePjxN7WJ-UGag3GKvRedBzhbpH4LjY8ITOfxay8@z>

> diff --git a/pkgs/by-name/mu/multipath-tools/package.nix b/pkgs/by-name/mu/multipath-tools/package.nix
> @@ -71,10 +72,15 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    doInstallCheck = true;
>  
> +  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;

ℹ️ pkg-config module libdmmp exists at version 0.2.0 != 0.14.3 (drv version)
