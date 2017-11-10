From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] bfd, opcodes: Init separate derivations for binutils libraries
Date: Fri, 10 Nov 2017 22:30:46 +0000
Message-ID: <30484.rc150352280@nixpkgs.nixlore.dev>
In-Reply-To: <30484.rc144978355@nixpkgs.nixlore.dev>
References: <30484@nixpkgs.nixlore.dev> <30484.rc144978355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30484#discussion_r150352280
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7796,6 +7800,10 @@ with pkgs;
>  
>    belle-sip = callPackage ../development/libraries/belle-sip { };
>  
> +  libbfd = callPackage ../development/libraries/libbfd { };

Maybe rename `binutils-opcodes` to `libopcodes` for consistency with `libbfd`? It seems to be known under this name, e.g. in http://mkfs.github.io/ and https://pypi.python.org/pypi/pybfd
