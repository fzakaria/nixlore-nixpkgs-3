From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texinfo: fix cross
Date: Mon, 22 Jan 2018 23:59:27 +0000
Message-ID: <34180.rc163108001@nixpkgs.nixlore.dev>
In-Reply-To: <34180.patch.f57fc787fd33@nixpkgs.nixlore.dev>
References: <34180@nixpkgs.nixlore.dev> <34180.patch.f57fc787fd33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34180#discussion_r163108001
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/texinfo/5.2.nix b/pkgs/development/tools/misc/texinfo/5.2.nix
> @@ -1,15 +1,22 @@
> [...]
>      url = "mirror://gnu/texinfo/${name}.tar.xz";
>      sha256 = "1njfwh2z34r2c4r0iqa7v24wmjzvsfyz4vplzry8ln3479lfywal";
>    };
>  
> +  # We need a native compiler to build perl XS extensions
> +  # when cross-compiling.
> +  depsBuildBuild = [ buildPackages.stdenv.cc ];
> +  nativeBuildInputs = [ perl ];

Do we need native perl too then?
