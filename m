From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add jackline and (updated) ocaml-dependencies
Date: Thu, 03 Nov 2016 12:53:49 +0000
Message-ID: <20090.rc86335283@nixpkgs.nixlore.dev>
In-Reply-To: <20090.rc86325490@nixpkgs.nixlore.dev>
References: <20090@nixpkgs.nixlore.dev> <20090.rc86325490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20090#discussion_r86335283
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/notty/default.nix b/pkgs/development/ocaml-modules/notty/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    owner  = "pqwy";
> +    repo   = "notty";
> +    rev    = "v${version}";
> +    sha256 = "0bw3bq8z2y1rhc20zn13s78sazywyzpg8nmyjch33p7ypxfglf01";
> +  };
> +
> +  buildInputs = [ findlib ];
> +  propagatedBuildInputs = [ lwt result uucp uuseg uutf ];

Was about the propagated vs normal build inputs, apparently ocaml needs some packages propagated.
