From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.crypto-commons: init at unstable-2019-11-08
Date: Fri, 08 Nov 2019 21:49:33 +0000
Message-ID: <73069.rc344380536@nixpkgs.nixlore.dev>
In-Reply-To: <73069.patch.ab98be76b7a1@nixpkgs.nixlore.dev>
References: <73069@nixpkgs.nixlore.dev> <73069.patch.ab98be76b7a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73069#discussion_r344380536
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/crypto-commons/default.nix b/pkgs/development/python-modules/crypto-commons/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +, lib
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "crypto-commons";
> +  version = "unstable-2019-11-08";
> +
> +  checkInputs = [ gmpy2 ];

just a personal taste, but i would move checkInputs below src
