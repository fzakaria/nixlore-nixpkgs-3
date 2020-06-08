From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] liberfa: init at 1.7.0
Date: Mon, 08 Jun 2020 10:52:02 +0000
Message-ID: <79842.rc436610795@nixpkgs.nixlore.dev>
In-Reply-To: <79842.patch.5fe5be3d8690@nixpkgs.nixlore.dev>
References: <79842@nixpkgs.nixlore.dev> <79842.patch.5fe5be3d8690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79842#discussion_r436610795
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
> +    description = "Essential Routines for Fundamental Astronomy";
> +    homepage = "https://github.com/liberfa/erfa";
> +    license = "licenses.erfa";

- this should not be a string, but instead (if `erfa` is defined in `licenses`): `license = licenses.erfa`
- but, since the license is specific to this one package, it would be better to leave it out of `licenses` and just define it here (`license = { ... what you currently put in licenses ...}`).
