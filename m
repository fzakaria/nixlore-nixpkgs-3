From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xrectsel: init at 0.3.2
Date: Thu, 15 Dec 2016 00:00:04 +0000
Message-ID: <21153.rc92518505@nixpkgs.nixlore.dev>
In-Reply-To: <21153.patch.e4aa551e12b2@nixpkgs.nixlore.dev>
References: <21153@nixpkgs.nixlore.dev> <21153.patch.e4aa551e12b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21153#discussion_r92518505
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xrectsel/default.nix b/pkgs/tools/X11/xrectsel/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  version = "0.3.2";
> +
> +  src = fetchurl {
> +    url = "https://github.com/lolilolicon/xrectsel/archive/${version}.tar.gz";
> +    sha256 = "11g7zlbl80skbqfkvhgd1my4qy1c6a9py7kw8qqha3i7ny5r4jqv";
> +  };
> +
> +  buildInputs = [ autoconf automake libX11 ];

autoreconfHook in buildInputs probably makes your `preConfigure` step unnecessary, if it just do autotools stuff.
