From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuradio-limesdr: init at 1.0.0-RC
Date: Sat, 22 Sep 2018 23:15:53 +0000
Message-ID: <47176.rc219684215@nixpkgs.nixlore.dev>
In-Reply-To: <47176.patch.58d541213dc7@nixpkgs.nixlore.dev>
References: <47176@nixpkgs.nixlore.dev> <47176.patch.58d541213dc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47176#discussion_r219684215
X-GitHub-Login: xeji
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

`cmake` definitely belongs in `nativeBuildInputs`. I'm not sure about `swig` - is it used at runtime or only at buildtime?
