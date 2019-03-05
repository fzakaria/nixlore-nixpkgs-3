From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openafs: fix OpenAFS 1.6 on Linux 4.20
Date: Tue, 05 Mar 2019 18:33:10 +0000
Message-ID: <56862.rc262629448@nixpkgs.nixlore.dev>
In-Reply-To: <56862.patch.a1fb8fa3ea84@nixpkgs.nixlore.dev>
References: <56862@nixpkgs.nixlore.dev> <56862.patch.a1fb8fa3ea84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56862#discussion_r262629448
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/openafs/1.6/default.nix b/pkgs/servers/openafs/1.6/default.nix
> @@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [ ncurses ];
>  
> -  patches = stdenv.lib.optional (tsmbac != null) ./tsmbac.patch;
> +  patches = stdenv.lib.optional (tsmbac != null) ./patches/tsmbac.patch;

Perhaps lets not move this for now?
