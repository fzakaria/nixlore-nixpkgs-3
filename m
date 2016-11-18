From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-notty: init at 0.1.1
Date: Fri, 18 Nov 2016 16:00:52 +0000
Message-ID: <20527.rc88683679@nixpkgs.nixlore.dev>
In-Reply-To: <20527.patch.15004268d7af@nixpkgs.nixlore.dev>
References: <20527@nixpkgs.nixlore.dev> <20527.patch.15004268d7af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20527#discussion_r88683679
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/notty/default.nix b/pkgs/development/ocaml-modules/notty/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  };
> +
> +  buildInputs = [ findlib ];
> +  propagatedBuildInputs = [ result uucp uuseg uutf ] ++
> +                          optional withLwt [ lwt ];
> +
> +  configureFlags = [ "--enable-unix" ] ++
> +                   optional withLwt ["--enable-lwt"];

Square brackets should not be there.

Also, `enable` is the default: you should explicitly say `disable-lwt` if it is not available.
