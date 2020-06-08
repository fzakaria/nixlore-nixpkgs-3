From: "mir06" <mir06@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] liberfa: init at 1.7.0
Date: Mon, 08 Jun 2020 12:44:53 +0000
Message-ID: <79842.rc436664334@nixpkgs.nixlore.dev>
In-Reply-To: <79842.rc436610795@nixpkgs.nixlore.dev>
References: <79842@nixpkgs.nixlore.dev> <79842.rc436610795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79842#discussion_r436664334
X-GitHub-Login: mir06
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

- yes of course, I removed with the quotes.
- so it would be possible to pack the license information into the `default.nix`? It is true that this is a special license that will most probably not be used anywhere else. But I suppose this is valid for some others already defined there as well.
