From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] crystal: change all crystal programs to use buildCrystalPackage and update pkgs
Date: Wed, 22 Apr 2020 06:44:39 +0000
Message-ID: <83054.rc412712694@nixpkgs.nixlore.dev>
In-Reply-To: <83054.rc412712115@nixpkgs.nixlore.dev>
References: <83054@nixpkgs.nixlore.dev> <83054.rc412712115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83054#discussion_r412712694
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/shards/default.nix b/pkgs/development/tools/build-managers/shards/default.nix
> @@ -1,22 +1,27 @@
> [...]
>    version = "0.10.0";
>  
>    src = fetchFromGitHub {
> -    owner  = "crystal-lang";
> -    repo   = "shards";
> -    rev    = "v${version}";
> -    sha256 = "1bjy3hcdqq8769bx73f3pwn26rnkj23dngyfbw4iv32bw23x1d49";
> +    owner = "peterhoeg";

Ah. This is the vendored version. Maybe [nix-community](https://github.com/nix-community) would be a better place for this, so we can add more contributors easier.
