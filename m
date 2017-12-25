From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchurl: add user agent
Date: Mon, 25 Dec 2017 13:38:51 +0000
Message-ID: <17757.rc158644383@nixpkgs.nixlore.dev>
In-Reply-To: <17757.patch.f44012ba1053@nixpkgs.nixlore.dev>
References: <17757@nixpkgs.nixlore.dev> <17757.patch.f44012ba1053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17757#discussion_r158644383
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
> @@ -132,6 +132,8 @@ else stdenv.mkDerivation {
>  
>    impureEnvVars = impureEnvVars ++ netrcImpureEnvVars;
>  
> +  nixpkgsVersion = fileContents ../../../.version;

Why not just export the major version from `lib`?
