From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] almonds: init at 2015-12-27
Date: Mon, 22 Jan 2018 23:11:23 +0000
Message-ID: <34169.rc163099148@nixpkgs.nixlore.dev>
In-Reply-To: <34169.patch.8e8a259df4db@nixpkgs.nixlore.dev>
References: <34169@nixpkgs.nixlore.dev> <34169.patch.8e8a259df4db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34169#discussion_r163099148
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/almonds/default.nix b/pkgs/applications/science/math/almonds/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    pythonPackages.pillow
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Terminal Mandelbrot fractal viewer";
> +    homepage = https://github.com/Tenchi2xh/Almonds;
> +    maintainers = with maintainers; [ infinisil ];
> +    platforms = platforms.linux;

Any reason for this?
It should build on Darwin as well. Since `buildPythonApplication` automatically sets the platform, you can just leave out `platforms`.
