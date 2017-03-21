From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add nixos test for radicale
Date: Tue, 21 Mar 2017 04:14:33 +0000
Message-ID: <22683.rc107069858@nixpkgs.nixlore.dev>
In-Reply-To: <22683.rc101714345@nixpkgs.nixlore.dev>
References: <22683@nixpkgs.nixlore.dev> <22683.rc101714345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22683#discussion_r107069858
X-GitHub-Login: aneeshusa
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

Yeah, `bcrypt` needs to be propagated for modules that depend on `passlib` to be able to use the `bcrypt` backend. I added this to the commit message.
