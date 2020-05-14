From: "c00w" <c00w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Modify buildGoModules to use -mod=vendor instead of the go package cache.
Date: Thu, 14 May 2020 04:10:36 +0000
Message-ID: <86376.rc424860046@nixpkgs.nixlore.dev>
In-Reply-To: <86376.rc424300749@nixpkgs.nixlore.dev>
References: <86376@nixpkgs.nixlore.dev> <86376.rc424300749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86376#discussion_r424860046
X-GitHub-Login: c00w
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

These sources are from a release, not from git. There are changes (namely the addition of the vendor folder), that let it build. Added comment.
