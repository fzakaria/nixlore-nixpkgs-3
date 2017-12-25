From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchurl: add user agent
Date: Mon, 25 Dec 2017 13:45:07 +0000
Message-ID: <17757.rc158644613@nixpkgs.nixlore.dev>
In-Reply-To: <17757.rc158644383@nixpkgs.nixlore.dev>
References: <17757@nixpkgs.nixlore.dev> <17757.rc158644383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17757#discussion_r158644613
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
> @@ -132,6 +132,8 @@ else stdenv.mkDerivation {
>  
>    impureEnvVars = impureEnvVars ++ netrcImpureEnvVars;
>  
> +  nixpkgsVersion = fileContents ../../../.version;

`lib` doesn't export major version specifically, only suffixed version: https://github.com/NixOS/nixpkgs/blob/b5a61f2c599ac665e3c3129258ea8671cb5760af/lib/trivial.nix#L62-L65
