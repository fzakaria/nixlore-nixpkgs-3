From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texpretty: init at 0.02
Date: Mon, 19 Mar 2018 10:18:30 +0000
Message-ID: <35538.rc175384059@nixpkgs.nixlore.dev>
In-Reply-To: <35538.patch.00c7fac3300d@nixpkgs.nixlore.dev>
References: <35538@nixpkgs.nixlore.dev> <35538.patch.00c7fac3300d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35538#discussion_r175384059
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/texpretty/default.nix b/pkgs/tools/text/texpretty/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  version = "0.02";
> +
> +  src = fetchurl {
> +    sha256 = "1ixnlwz0hzqx9mync630pd5gh26mdlz1ah9mr5qjz1b0gpl0p9sm";
> +    url = http://ftp.math.utah.edu/pub/texpretty/texpretty-0.02.tar.gz;
> +  };
> +
> +  buildInputs = [ nettools perl texinfo bison flex pkgconfig ];

`pkgconfig` belongs into `nativeBuildInputs`
