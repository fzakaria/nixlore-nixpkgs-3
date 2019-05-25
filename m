From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbe: init at unstable-2019-05-15
Date: Sat, 25 May 2019 09:31:56 +0000
Message-ID: <61941.rc287557097@nixpkgs.nixlore.dev>
In-Reply-To: <61941.rc287355136@nixpkgs.nixlore.dev>
References: <61941@nixpkgs.nixlore.dev> <61941.rc287355136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61941#discussion_r287557097
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/qbe/default.nix b/pkgs/development/compilers/qbe/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  };
> +
> +  makeFlags = [ "PREFIX=$(out)" ];
> +  meta = with stdenv.lib; {
> +    homepage = "https://c9x.me/compile/";
> +    description = "A small compiler backend written in C";
> +    maintainers = with maintainers; [ fgaz ];
> +    license = licenses.mit;

From the website:
>  QBE is known to compile and pass its test suite on the following x64 operating systems.
>
>    Linux
>    FreeBSD
>    Mac OS X 

...but the aarch64 builder managed to build it, so I guess "all" is appropriate. Can you trigger a darwin build?

edit: not so sure about that anymore... there are lots of exotic platforms in platforms.nix. Does keeping "all" do any harm?
