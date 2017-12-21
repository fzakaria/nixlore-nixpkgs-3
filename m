From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-bitcoinlib: init at 0.9.0
Date: Thu, 21 Dec 2017 19:48:55 +0000
Message-ID: <32948.rc158363531@nixpkgs.nixlore.dev>
In-Reply-To: <32948.rc158363001@nixpkgs.nixlore.dev>
References: <32948@nixpkgs.nixlore.dev> <32948.rc158363001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32948#discussion_r158363531
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bitcoinlib/default.nix b/pkgs/development/python-modules/bitcoinlib/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner  = "petertodd";
> +    rev    = "7a8a47ec6b722339de1d0a8144e55b400216f90f";
> +    repo   = "python-bitcoinlib";
> +    sha256 = "1s1jm2nid7ab7yiwlp1n2v3was9i4q76xmm07wvzpd2zvn5zb91z";
> +  };
> +
> +  propagatedBuildInputs = [ openssl ];

I get this error if I don't do this: `OSError: libeay32: cannot open shared object file: No such file or directory` ¯\_(ツ)_/¯
