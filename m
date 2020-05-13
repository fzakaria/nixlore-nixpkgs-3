From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Modify buildGoModules to use -mod=vendor instead of the go package cache.
Date: Wed, 13 May 2020 09:28:27 +0000
Message-ID: <86376.rc424300749@nixpkgs.nixlore.dev>
In-Reply-To: <86376.patch.e6907df0618b@nixpkgs.nixlore.dev>
References: <86376@nixpkgs.nixlore.dev> <86376.patch.e6907df0618b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86376#discussion_r424300749
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/ipfs/default.nix b/pkgs/applications/networking/ipfs/default.nix
> @@ -1,29 +1,29 @@
> [...]
>    rev = "v${version}";
>  
> -  src = fetchFromGitHub {
> -    owner = "ipfs";
> -    repo = "go-ipfs";
> -    inherit rev;
> -    sha256 = "11l55hlbixv1i25d3n216pkrwgcgac99fa88lyy3dailvminqxw7";
> +  src = fetchurl {

Why not using `fetchFromGithub`?
