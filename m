From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] twa: 1.8.0 -> 1.9.1
Date: Sat, 09 Nov 2019 14:52:03 +0000
Message-ID: <72742.rc344447250@nixpkgs.nixlore.dev>
In-Reply-To: <72742.patch.776d4c13acda@nixpkgs.nixlore.dev>
References: <72742@nixpkgs.nixlore.dev> <72742.patch.776d4c13acda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72742#discussion_r344447250
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/twa/default.nix b/pkgs/tools/networking/twa/default.nix
> @@ -12,18 +13,24 @@
> [...]
>  
> -  buildInputs = [ makeWrapper bash gawk curl netcat host.dnsutils ];
> +  buildInputs = [ bash
> +                  curl
> +                  gawk
> +                  host.dnsutils
> +                  jq
> +                  makeWrapper

`makeWrapper` belongs in `nativeBuildInputs` as it's used during build but not necessary at runtime.
