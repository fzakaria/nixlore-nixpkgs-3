From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] percona-toolkit: init at 3.0.11
Date: Sun, 15 Jul 2018 17:43:04 +0000
Message-ID: <43568.rc202549062@nixpkgs.nixlore.dev>
In-Reply-To: <43568.rc202548446@nixpkgs.nixlore.dev>
References: <43568@nixpkgs.nixlore.dev> <43568.rc202548446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43568#discussion_r202549062
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -12122,6 +12122,25 @@ let self = _self // overrides; _self = with self; {
> [...]
>    };
>  
> +  PerconaToolkit = buildPerlPackage rec {
> +    name = "Percona-Toolkit-3.0.11";
> +    src = fetchFromGitHub {
> +      owner = "percona";
> +      repo = "percona-toolkit";
> +      rev = "${version}";

Fixed.
