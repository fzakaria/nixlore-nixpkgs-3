From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaver-wps-t6x: 1.5.2 -> 1.6.3
Date: Wed, 08 Nov 2017 16:18:06 +0000
Message-ID: <31397.rc149717929@nixpkgs.nixlore.dev>
In-Reply-To: <31397.patch.2b409cc7c3cd@nixpkgs.nixlore.dev>
References: <31397@nixpkgs.nixlore.dev> <31397.patch.2b409cc7c3cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31397#discussion_r149717929
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/reaver-wps-t6x/default.nix b/pkgs/tools/networking/reaver-wps-t6x/default.nix
> @@ -1,33 +1,24 @@
> [...]
> -
> -  configureFlags = "--sysconfdir=${confdir}";
> +  sourceRoot = "reaver-wps-fork-t6x-v${version}-src/src";
>  
>    installPhase = ''
> -    mkdir -p $out/{bin,etc}
> -    cp reaver.db $out/etc/
> +    mkdir -p $out/bin

~~Isn't this redundant with the previous `mkdir -p $out/{bin,etc}` ?~~
Ok now
