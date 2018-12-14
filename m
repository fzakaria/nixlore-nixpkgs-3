From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pagmo2, pythonPackages.pygmo fixes
Date: Fri, 14 Dec 2018 18:24:04 +0000
Message-ID: <51959.rc241846334@nixpkgs.nixlore.dev>
In-Reply-To: <51959.patch.3eb461dedb76@nixpkgs.nixlore.dev>
References: <51959@nixpkgs.nixlore.dev> <51959.patch.3eb461dedb76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51959#discussion_r241846334
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pagmo2/default.nix b/pkgs/development/libraries/pagmo2/default.nix
> @@ -11,32 +11,33 @@
> [...]
>       owner = "esa";
>       repo = "pagmo2";
>       rev = "v${version}";
> -     sha256 = "1xwxamcn3fkwr62jn6bkanrwy0cvsksf75hfwx4fvl56awnbz41z";
> +     sha256 = "0al2i59m5qr83wz5n5408zvys0b3mc40rszf0l5b9a0gp1axj400";
>    };
>  
>    buildInputs = [ cmake eigen nlopt ipopt boost ];

Just put the `cmake` here in `nativeBuildInputs` and drop it from `pagmo2WithPython`'s `buildInputs`.
