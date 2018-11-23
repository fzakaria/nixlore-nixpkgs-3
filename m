From: "jhillyerd" <jhillyerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imwheel: init at 1.0.0pre12
Date: Fri, 23 Nov 2018 23:04:25 +0000
Message-ID: <50868.rc236025143@nixpkgs.nixlore.dev>
In-Reply-To: <50868.rc236024771@nixpkgs.nixlore.dev>
References: <50868@nixpkgs.nixlore.dev> <50868.rc236024771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50868#discussion_r236025143
X-GitHub-Login: jhillyerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/imwheel/default.nix b/pkgs/tools/X11/imwheel/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    url = "mirror://sourceforge/imwheel/${name}.tar.gz";
> +    sha256 = "2320ed019c95ca4d922968e1e1cbf0c075a914e865e3965d2bd694ca3d57cfe3";
> +  };
> +
> +  buildInputs = [ libX11 libXext libXi libXmu libXt libXtst ];
> +
> +  postPatch = ''
> +    substituteInPlace Makefile.in --replace "ETCDIR = " "ETCDIR = $out"

Running it in debug mode `-D`, it doesn't mention loading the system wide rc file, only my personal one.  If I move my personal rc file out of the way, and run with debug:
```
getRC:filename="/home/james/.imwheelrc"
uid=1001 euid=1001
gid=100 egid=100
/home/james/.imwheelrc: No such file or directory
/home/james/.imwheelrc: file permissions for your REAL user do not allow you to read it!
getRC:filename="/etc/X11/imwheel/imwheelrc"
uid=1001 euid=1001
gid=100 egid=100
/etc/X11/imwheel/imwheelrc: No such file or directory
/etc/X11/imwheel/imwheelrc: file permissions for your REAL user do not allow you to read it!
```

so I think it's fallback only, but we should fix the path.
