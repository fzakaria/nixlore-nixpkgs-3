From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] liberfa: init at 1.7.0
Date: Mon, 08 Jun 2020 17:03:59 +0000
Message-ID: <79842.rc436858356@nixpkgs.nixlore.dev>
In-Reply-To: <79842.rc436610795@nixpkgs.nixlore.dev>
References: <79842@nixpkgs.nixlore.dev> <79842.rc436610795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79842#discussion_r436858356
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

Yes, that's possible. There is no difference between importing it from `licenses` or just specifying it directly.

> But I suppose this is valid for some others already defined there as well.

That may be true. nixpkgs is huge and there are a lot of good, bad and ugly examples for pretty much everything ;) I try to hold new additions to a higher standard.

Its better to include it in the file, since its very local to the package and might need to change with it / be removed with it. It also makes it very clear that this is a custom license.
