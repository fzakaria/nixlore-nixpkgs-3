From: "4z3" <4z3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: Update version to 1.13
Date: Mon, 16 Sep 2019 20:11:24 +0000
Message-ID: <68810.rc324863529@nixpkgs.nixlore.dev>
In-Reply-To: <68810.patch.2a774af47332@nixpkgs.nixlore.dev>
References: <68810@nixpkgs.nixlore.dev> <68810.patch.2a774af47332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68810#discussion_r324863529
X-GitHub-Login: 4z3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.12.nix b/pkgs/development/compilers/go/1.12.nix
> @@ -30,11 +30,11 @@ in
>  
>  stdenv.mkDerivation rec {
>    pname = "go";
> -  version = "1.12.9";
> +  version = "1.13";

I think we should keep both 1.12 and 1.13 around for a while, as both considered stable upstream at the moment. If we really want to keep only 1.13, then we should at least reflect that in the file name (it's currently called 1.12.nix), and we should also rename the attributes `go_1_12` and `buildGo112*` in pkgs/all-packages/top-level.nix.
