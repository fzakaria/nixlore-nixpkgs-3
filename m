From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmesode: init at 0.9.1
Date: Sat, 17 Dec 2016 16:58:26 +0000
Message-ID: <21240.rc92924904@nixpkgs.nixlore.dev>
In-Reply-To: <21240.patch.fa967541bd75@nixpkgs.nixlore.dev>
References: <21240@nixpkgs.nixlore.dev> <21240.patch.fa967541bd75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21240#discussion_r92924904
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libmesode/default.nix b/pkgs/development/libraries/libmesode/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "boothj5";
> +    repo = "libmesode";
> +    rev = version;
> +    sha256 = "1zb1x422zkpnxrz9d2b7pmi8ms60lbw49yh78mydqfypsmj2iyfh";
> +  };
> +
> +  buildInputs = [ automake autoconf openssl expat libtool pkgconfig check ];

`automake` and `autoconf` can be replaced by `autoreconfHook`
