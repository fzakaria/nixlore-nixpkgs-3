From: "thufschmitt" <thufschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add nixos test for radicale
Date: Fri, 17 Feb 2017 09:08:31 +0000
Message-ID: <22683.rc101714345@nixpkgs.nixlore.dev>
In-Reply-To: <22683.patch.0168e48186bd@nixpkgs.nixlore.dev>
References: <22683@nixpkgs.nixlore.dev> <22683.patch.0168e48186bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22683#discussion_r101714345
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -8622,7 +8622,7 @@ in {
>        sha256 = "1z27wdxs5rj5xhhqfzvzn3yg682irkxw6dcs5jj7mcf97psk8gd8";
>      };
>  
> -    buildInputs = with self; [ nose pybcrypt];
> +    propagatedBuildInputs = with self; [ nose bcrypt ];

Is there a reason why you moved it from `buildInputs` to `propagatedBuildInputs` ?
