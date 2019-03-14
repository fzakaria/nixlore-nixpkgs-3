From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] junkie: init at 2.8.0
Date: Thu, 14 Mar 2019 19:10:03 +0000
Message-ID: <57510.rc265725859@nixpkgs.nixlore.dev>
In-Reply-To: <57510.patch.1881bd83ccd6@nixpkgs.nixlore.dev>
References: <57510@nixpkgs.nixlore.dev> <57510.patch.1881bd83ccd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57510#discussion_r265725859
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/junkie/default.nix b/pkgs/tools/networking/junkie/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  name = "junkie-${version}";
> +  version = "2.8.0";
> +
> +  src = fetchurl {
> +    url = https://github.com/rixed/junkie/archive/v2.8.0.tar.gz;
> +    sha256 = "c9b57bd6e06d4f90e6a88b775f33fa00f66313ba0f663df70198eddf1d4be298";
> +  };
> +  buildInputs = [ pkgconfig libpcap guile openssl ];

`pkgconfig` should be in `nativeBuildInputs` because it's only used at build time
