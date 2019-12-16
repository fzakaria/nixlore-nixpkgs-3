From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiorun: init at 2019.11.1
Date: Mon, 16 Dec 2019 22:05:19 +0000
Message-ID: <75797.rc358490576@nixpkgs.nixlore.dev>
In-Reply-To: <75797.rc358489636@nixpkgs.nixlore.dev>
References: <75797@nixpkgs.nixlore.dev> <75797.rc358489636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75797#discussion_r358490576
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiorun/default.nix b/pkgs/development/python-modules/aiorun/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  checkInputs = [
> +    pytest
> +    pytestcov
> +    uvloop
> +  ];
> +
> +  checkPhase = ''
> +    pytest

So we no longer need to `HOME=$(mktemp -d)`? This is nice!
