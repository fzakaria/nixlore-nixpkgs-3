From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kops: fix hash
Date: Fri, 01 May 2020 11:14:21 +0000
Message-ID: <86457.rc418503698@nixpkgs.nixlore.dev>
In-Reply-To: <86457.rc418501851@nixpkgs.nixlore.dev>
References: <86457@nixpkgs.nixlore.dev> <86457.rc418501851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86457#discussion_r418503698
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kops/default.nix b/pkgs/applications/networking/cluster/kops/default.nix
> @@ -58,6 +58,6 @@ in rec {
>  
>    kops_1_16 = mkKops {
>      version = "1.16.1";
> -    sha256 = "08vy57ln0qar961sf9vbrh29f04qj5siqsfim1kqwvj5xrvwa39i";
> +    sha256 = "04ji1703z6b3rd4wmccah68api0jj2bndzkgdzqi855gccqbmi5g";

I did locally replace with all-zeros and TOFU-copied in the hash I got, and successfully built.

Seems this is also [what hydra sees](https://hydra.nixos.org/build/117730286/nixlog/1), so I'd assume ofborg is wrong here.

Can you checkout locally too?
