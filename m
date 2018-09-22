From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuradio-limesdr: init at 1.0.0-RC
Date: Sat, 22 Sep 2018 23:48:04 +0000
Message-ID: <47176.rc219684640@nixpkgs.nixlore.dev>
In-Reply-To: <47176.rc219684215@nixpkgs.nixlore.dev>
References: <47176@nixpkgs.nixlore.dev> <47176.rc219684215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47176#discussion_r219684640
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gnuradio/limesdr.nix b/pkgs/applications/misc/gnuradio/limesdr.nix
> @@ -0,0 +1,34 @@
> [...]
> +    repo = "gr-limesdr";
> +    rev = "v${version}";
> +    sha256 = "0b34mg9nfar2gcir98004ixrxmxi8p3p2hrvvi1razd869x2a0lf";
> +  };
> +
> +  buildInputs = [
> +    cmake boost gnuradio limesuite
> +  ] ++ stdenv.lib.optionals pythonSupport [ python swig ];

Yes for `cmake`. That was a copy'n paste mistake (it's wrong in all other gr modules). With `swig` I am not a 100% sure but there are some derivations that put into `nativeBuildInputs`.
