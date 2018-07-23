From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Libprefixed to multioutput/heimdal
Date: Mon, 23 Jul 2018 15:17:04 +0000
Message-ID: <42295.rc204441469@nixpkgs.nixlore.dev>
In-Reply-To: <42295.patch.5a59d5e13143@nixpkgs.nixlore.dev>
References: <42295@nixpkgs.nixlore.dev> <42295.patch.5a59d5e13143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42295#discussion_r204441469
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kerberos/heimdal.nix b/pkgs/development/libraries/kerberos/heimdal.nix
> @@ -21,53 +16,49 @@ stdenv.mkDerivation rec {
>      sha256 = "1j38wjj4k0q8vx168k3d3k0fwa8j1q5q8f2688nnx1b9qgjd6w1d";
>    };
>  
> +  outputs = [ "out" "bin" "dev" "man" "info" ];

I would just leave out the bin output. It is fine to have binaries in out.
