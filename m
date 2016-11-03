From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add jackline and (updated) ocaml-dependencies
Date: Thu, 03 Nov 2016 11:41:18 +0000
Message-ID: <20090.rc86325540@nixpkgs.nixlore.dev>
In-Reply-To: <20090.patch.02388e9ba559@nixpkgs.nixlore.dev>
References: <20090@nixpkgs.nixlore.dev> <20090.patch.02388e9ba559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20090#discussion_r86325540
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/notty/default.nix b/pkgs/development/ocaml-modules/notty/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  configureFlags = [ "--enable-unix" ] ++
> +                   (if lwt != null then [ "--enable-lwt" ] else []);
> +  configurePhase = "./configure --prefix $out $configureFlags";
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/pqwy/notty/tree/master;
> +    description = "Declarative terminal graphics for OCaml";

.
