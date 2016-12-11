From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pytun: init at 2.2.1
Date: Sun, 11 Dec 2016 15:46:07 +0000
Message-ID: <21074.rc91858297@nixpkgs.nixlore.dev>
In-Reply-To: <21074.patch.54ce9f0b7c1b@nixpkgs.nixlore.dev>
References: <21074@nixpkgs.nixlore.dev> <21074.patch.54ce9f0b7c1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21074#discussion_r91858297
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -9114,6 +9114,27 @@ in {
>  
>    };
>  
> +  pytun = buildPythonPackage rec {
> +    name = "pytun-${version}";
> +    version = "2.2.1";
> +    rev = "v${version}";
> +

Please add `doCheck = false;` if there are no tests, which can be run without root privileges.
