From: "c00w" <c00w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipfs: 0.4.19 -> 0.4.20
Date: Thu, 25 Apr 2019 04:59:41 +0000
Message-ID: <60148.rc278396300@nixpkgs.nixlore.dev>
In-Reply-To: <60148.r230450997@nixpkgs.nixlore.dev>
References: <60148@nixpkgs.nixlore.dev> <60148.r230450997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60148#discussion_r278396300
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3658,7 +3658,9 @@ in
>    iperf3 = callPackage ../tools/networking/iperf/3.nix { };
>    iperf = iperf3;
>  
> -  ipfs = callPackage ../applications/networking/ipfs { };
> +  ipfs = callPackage ../applications/networking/ipfs {
> +    buildGoPackage = buildGo112Package;

This shouldn't be needed - buildGoPackage is already set to this.
