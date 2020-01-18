From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.binwalk 2.1.1 -> 2.2.0
Date: Sat, 18 Jan 2020 01:32:28 +0000
Message-ID: <77954.rc368196317@nixpkgs.nixlore.dev>
In-Reply-To: <77954.rc368189186@nixpkgs.nixlore.dev>
References: <77954@nixpkgs.nixlore.dev> <77954.rc368189186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77954#discussion_r368196317
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/binwalk/default.nix b/pkgs/development/python-modules/binwalk/default.nix
> @@ -10,24 +10,39 @@
> [...]
> -    sha256 = "0grid93yz6i6jb2zggrqncp5awdf7qi88j5y2k7dq0k9r6b8zydw";
> +    rev = "be738a52e09b0da2a6e21470e0dbcd5beb42ed1b";
> +    sha256 = "1bxgj569fzwv6jhcbl864nmlsi9x1k1r20aywjxc8b9b1zgqrlvc";
>    };
>  
>    propagatedBuildInputs = [ zlib xz ncompress gzip bzip2 gnutar p7zip cabextract lzma pycrypto ]
> -    ++ stdenv.lib.optional visualizationSupport pyqtgraph;
> +  ++ stdenv.lib.optional visualizationSupport pyqtgraph;

But binwalk also is an application -  currently everything in `propagatedBuildInputs` ends up in `$PYTHONPATH` - how would `binwalk-full` look like then?
