From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cliquer: init at 1.21
Date: Sat, 14 Apr 2018 07:59:20 +0000
Message-ID: <38795.rc181545294@nixpkgs.nixlore.dev>
In-Reply-To: <38795.rc181151221@nixpkgs.nixlore.dev>
References: <38795@nixpkgs.nixlore.dev> <38795.rc181151221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38795#discussion_r181545294
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/cliquer/default.nix b/pkgs/development/libraries/science/math/cliquer/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +, autoreconfHook
> +}:
> +
> +stdenv.mkDerivation rec {
> +  version = "1.21";
> +  name = "cliquer-${version}";
> +
> +  # autotoolized version of the original cliquer

You could use
```
downloadPage = src.meta.homepage;
```
