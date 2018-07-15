From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] percona-toolkit: init at 3.0.11
Date: Sun, 15 Jul 2018 17:29:39 +0000
Message-ID: <43568.rc202548761@nixpkgs.nixlore.dev>
In-Reply-To: <43568.rc202548425@nixpkgs.nixlore.dev>
References: <43568@nixpkgs.nixlore.dev> <43568.rc202548425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43568#discussion_r202548761
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -12122,6 +12122,25 @@ let self = _self // overrides; _self = with self; {
> [...]
> +    name = "Percona-Toolkit-3.0.11";
> +    src = fetchFromGitHub {
> +      owner = "percona";
> +      repo = "percona-toolkit";
> +      rev = "${version}";
> +      sha256 = "18wxvp7psqrx0zdvg47azrals572hv9fx1s3p0q65s87lnk3q63l";
> +    };
> +    outputs = [ "out" ];

Error build without utputs = [ "out" ]; - 
nix build -f ~/works/src-nix/nixpkgs-my perlPackages.PerconaToolkit                                                     
builder for '/nix/store/6vv63471a14kdpprsrpa51g5gm1kwdhd-perl-Percona-Toolkit-3.0.11.drv' failed to produce output path '/nix/store/yx40qkihv0rm3psccm5d53j2pi0mxf19-perl-Percona-Toolkit-3.0.11-devdoc'
[0 built (1 failed), 0.0 MiB DL]
error: build of '/nix/store/6vv63471a14kdpprsrpa51g5gm1kwdhd-perl-Percona-Toolkit-3.0.11.drv' failed
