From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ephem: init at 3.7.6.0
Date: Sun, 24 Sep 2017 02:32:59 +0000
Message-ID: <29710.rc140645759@nixpkgs.nixlore.dev>
In-Reply-To: <29710.patch.03d0c15c3f7e@nixpkgs.nixlore.dev>
References: <29710@nixpkgs.nixlore.dev> <29710.patch.03d0c15c3f7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29710#discussion_r140645759
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ephem/default.nix b/pkgs/development/python-modules/ephem/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  # but there has not been a new release since then.
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Compute positions of the planets and stars";
> +    homepage = https://pypi.python.org/pypi/ephem/;
> +    license = licenses.lgpl3;
> +    maintainers = with stdenv.lib.maintainers; [ chrisrosset ];

The `with lib;` on `meta` means this can probably just be `with maintainers;` instead of `with stdenv.lib.maintainers;` I think.
