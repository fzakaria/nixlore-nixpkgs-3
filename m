From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maxscale: init at 2.1.17
Date: Sat, 17 Feb 2018 10:31:23 +0000
Message-ID: <33835.rc168918487@nixpkgs.nixlore.dev>
In-Reply-To: <33835.patch.125ed8d98fac@nixpkgs.nixlore.dev>
References: <33835@nixpkgs.nixlore.dev> <33835.patch.125ed8d98fac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33835#discussion_r168918487
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/maxscale/default.nix b/pkgs/tools/networking/maxscale/default.nix
> @@ -0,0 +1,126 @@
> [...]
> +    libaio libedit libtool libui libuuid zlib
> +  ];
> +
> +  patches = [ ./getopt.patch ];
> +
> +  preConfigure = ''
> +    for i in `grep -l -R '#include <getopt.h>' .`; do
> +      substituteInPlace $i --replace "#include <getopt.h>" "#include <${glibc.dev}/include/getopt.h>"

For a properly configured toolchain, it seems odd to have to substitute in a full path to the libc headers; what motivated this?
