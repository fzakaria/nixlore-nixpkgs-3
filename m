From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-kafka: init at 0.4
Date: Thu, 21 Nov 2019 07:10:40 +0000
Message-ID: <73584.rc348923454@nixpkgs.nixlore.dev>
In-Reply-To: <73584.patch.fb66ede5e127@nixpkgs.nixlore.dev>
References: <73584@nixpkgs.nixlore.dev> <73584.patch.fb66ede5e127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73584#discussion_r348923454
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/kafka/default.nix b/pkgs/development/ocaml-modules/kafka/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    repo = "ocaml-kafka";
> +    rev = version;
> +    sha256 = "0lb8x0wh7sf8v9mjwhq32azjz54kw49fsjfb7m76z4nhxfkjw5hy";
> +  };
> +
> +  buildInputs = [ ocaml findlib dune base cmdliner ocaml_lwt rdkafka zlib ];
> +
> +  propagatedBuildInputs = [ rdkafka zlib ];

The libraries that appear in `propagatedBuildInputs` need not be duplicated in the `buildInputs` list.
