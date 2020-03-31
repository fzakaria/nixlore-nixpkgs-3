From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] liberfa: init at 1.7.0
Date: Tue, 31 Mar 2020 15:14:19 +0000
Message-ID: <79842.rc400994893@nixpkgs.nixlore.dev>
In-Reply-To: <79842.patch.5fe5be3d8690@nixpkgs.nixlore.dev>
References: <79842@nixpkgs.nixlore.dev> <79842.patch.5fe5be3d8690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79842#discussion_r400994893
X-GitHub-Login: timokau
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

`license` should not be a link to the license file. Again, see https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes.
