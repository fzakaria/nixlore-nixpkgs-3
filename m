From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add spruned application and nixos module
Date: Thu, 15 Nov 2018 12:08:13 +0000
Message-ID: <50382.rc233817533@nixpkgs.nixlore.dev>
In-Reply-To: <50382.patch.e34041c3b766@nixpkgs.nixlore.dev>
References: <50382@nixpkgs.nixlore.dev> <50382.patch.e34041c3b766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50382#discussion_r233817533
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/altcoins/spruned/default.nix b/pkgs/applications/altcoins/spruned/default.nix
> @@ -0,0 +1,47 @@
> +{ stdenv, pythonPackages }:

Take the `python3Packages` argument instead. Or the `python3` argument (then `python3.pkgs` to get the packages).

Then you won't have to pass it in `altcoins/default.nix`.
