From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] liberfa: init at 1.7.0
Date: Mon, 25 May 2020 13:48:16 +0000
Message-ID: <79842.rc429944519@nixpkgs.nixlore.dev>
In-Reply-To: <79842.rc400994893@nixpkgs.nixlore.dev>
References: <79842@nixpkgs.nixlore.dev> <79842.rc400994893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79842#discussion_r429944519
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/liberfa/default.nix b/pkgs/development/libraries/liberfa/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  };
> +
> +  configureFlags = [ "--enable-shared" ];
> +
> +  meta = with stdenv.lib; {
> +    description = "A C library containing key algorithms for astronomy, and is based on the SOFA library published by the International Astronomical Union (IAU).";
> +    homepage = "https://github.com/liberfa/erfa";
> +    license = "https://github.com/liberfa/erfa/blob/master/LICENSE";

@timokau that license doesn't seem "standard", or like one of those available in https://github.com/NixOS/nixpkgs/blob/master/lib/licenses.nix . The manual says:

> [..] or in-place license description of the same format if the license is unlikely to be useful in another expression. 

Though I don't see a way to specify a "description" of _this_ license - it starts with a `Copyright (C) 2013-2014, NumFOCUS Foundation.` but after reading more it feels like it's a Free software...

I did a `git grep 'license =' | grep LICENSE` and there are some derivations that use a straight link to upstream's license, and some use `license.free` along with a comment to upstream's license file. Personally I like the approach of a straight link as it's parseble by Nix.
