From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dmd: 2.085.1 -> 2.091.1
Date: Sun, 19 Apr 2020 08:43:31 +0000
Message-ID: <82694.rc410853439@nixpkgs.nixlore.dev>
In-Reply-To: <82694.rc410703679@nixpkgs.nixlore.dev>
References: <82694@nixpkgs.nixlore.dev> <82694.rc410703679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82694#discussion_r410853439
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dmd/bootstrap.nix b/pkgs/development/compilers/dmd/bootstrap.nix
> @@ -0,0 +1,9 @@
> +{ callPackage }:
> +callPackage ./binary.nix {
> +  version = "2.090.1";

Ok so they have some technical reasons for that, with dmd there is none, they even build the same compiler again in their Continuous Integration: https://github.com/dlang/dmd/blob/master/.circleci/run.sh#L135

dmd is always guaranteed to be buildable by some old version upwards. That includes the latest.
