From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dashing: init at 2018-02-15
Date: Tue, 17 Apr 2018 14:26:35 +0000
Message-ID: <38813.rc182092274@nixpkgs.nixlore.dev>
In-Reply-To: <38813.patch.0f3291416404@nixpkgs.nixlore.dev>
References: <38813@nixpkgs.nixlore.dev> <38813.patch.0f3291416404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38813#discussion_r182092274
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/dashing/default.nix b/pkgs/tools/misc/dashing/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    url = "https://github.com/technosophos/dashing";
> +    sha256 = "066njyk3c1fqqr0v6aa6knp3dnksmh6hnl9d84fgd4wzyw3ma2an";
> +  };
> +
> +  goDeps = ./deps.nix;
> +
> +  # TODO: add metadata https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes
> +  meta = {

Nitpick, change to ```meta = with stdenv.lib; {``` so we can get rid of the ```stdenv.lib``` bits below.
