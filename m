From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Sane cross-compiling through bootstrapping
Date: Sat, 14 Jan 2017 01:28:51 +0000
Message-ID: <21268.rc96103733@nixpkgs.nixlore.dev>
In-Reply-To: <21268.rc96101297@nixpkgs.nixlore.dev>
References: <21268@nixpkgs.nixlore.dev> <21268.rc96101297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21268#discussion_r96103733
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/cross/default.nix b/pkgs/stdenv/cross/default.nix
> @@ -1,10 +1,10 @@
>  { lib
> -, system, platform, crossSystem, config
> +, localSystem, crossSystem, config

Ok, sorry for my super crafty names:

The 3 things which packages ought to solely use are `buildPlatform` `hostPlatform` and `targetPlatform`, one for each autoconf platform.

The dichotomy of `localSystem` and `crossSystem` is strictly for purposes of choosing a stdenv, where a more basic "dev" vs "deploy" is adequate for choosing the *goals* of the bootstrap.

Finally,  there is `stdenv.cross` for target (null if ==build) and `crossSystem` (again!) for host (null if ==build). [The two `crossSystem`s are actually equivalent as it turns out, but damn, I'm evil.]

So please, give me better nomenclature :)!
