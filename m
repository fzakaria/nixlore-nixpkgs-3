From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glui: fix build
Date: Fri, 22 Nov 2019 10:22:14 +0000
Message-ID: <73901.rc349526087@nixpkgs.nixlore.dev>
In-Reply-To: <73901.rc349492934@nixpkgs.nixlore.dev>
References: <73901@nixpkgs.nixlore.dev> <73901.rc349492934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73901#discussion_r349526087
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glui/default.nix b/pkgs/development/libraries/glui/default.nix
> @@ -1,8 +1,26 @@
> [...]
> +  src = fetchurl {
> +    url = "mirror://sourceforge/project/glui/Source/${version}/glui-${version}.tgz";
> +    sha256 = "11r7f0k5jlbl825ibhm5c6bck0fn1hbliya9x1f253ikry1mxvy1";
> +  };
> +
> +  buildInputs = [ freeglut libGLU libGL libXmu libXext libX11 libXi ];
> +
>    preConfigure = ''cd src'';

i thought the same thing, but the dirname seems to be related to the tarball it downloads.
