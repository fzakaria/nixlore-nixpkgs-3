From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] percona-toolkit: init at 3.0.11
Date: Sun, 15 Jul 2018 17:12:51 +0000
Message-ID: <43568.rc202548425@nixpkgs.nixlore.dev>
In-Reply-To: <43568.patch.e21606a645fd@nixpkgs.nixlore.dev>
References: <43568@nixpkgs.nixlore.dev> <43568.patch.e21606a645fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43568#discussion_r202548425
X-GitHub-Login: pSub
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

`out` is the default output. You don't have to specify it here.
