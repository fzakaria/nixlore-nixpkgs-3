From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add jackline and (updated) ocaml-dependencies
Date: Fri, 04 Nov 2016 16:44:33 +0000
Message-ID: <20090.rc86585582@nixpkgs.nixlore.dev>
In-Reply-To: <20090.rc86323223@nixpkgs.nixlore.dev>
References: <20090@nixpkgs.nixlore.dev> <20090.rc86323223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20090#discussion_r86585582
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/jackline/default.nix b/pkgs/applications/networking/instant-messengers/jackline/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  installPhase = ''
> +    opam-installer --prefix=$out --script | sh
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/hannesm/jackline;
> +    description = "terminal-based XMPP client purely in OCaml";

[CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md) reads: “`meta.description` should […] Not have a dot at the end”
