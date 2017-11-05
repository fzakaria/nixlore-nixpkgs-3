From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [RFC] A large batch of cross-compilation fixes
Date: Sun, 05 Nov 2017 23:19:01 +0000
Message-ID: <30882.rc148974943@nixpkgs.nixlore.dev>
In-Reply-To: <30882.rc148972614@nixpkgs.nixlore.dev>
References: <30882@nixpkgs.nixlore.dev> <30882.rc148972614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30882#discussion_r148974943
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/iptables/default.nix b/pkgs/os-specific/linux/iptables/default.nix
> @@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
>    buildInputs = [ libnetfilter_conntrack libnftnl libmnl ];
>  
>    preConfigure = ''
> -    export NIX_LDFLAGS="$NIX_LDFLAGS -lmnl -lnftnl"
> +    export NIX_LDFLAGS="$NIX_LDFLAGS -lmnl -lnftnl -ldl"
>    '';

Thanks! Fixed in my local branch.
