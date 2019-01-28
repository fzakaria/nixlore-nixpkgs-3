From: "Ptival" <Ptival@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.coq-extensible-records: init at 1.2.0
Date: Mon, 28 Jan 2019 00:36:51 +0000
Message-ID: <54602.rc251262242@nixpkgs.nixlore.dev>
In-Reply-To: <54602.rc251186870@nixpkgs.nixlore.dev>
References: <54602@nixpkgs.nixlore.dev> <54602.rc251186870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54602#discussion_r251262242
X-GitHub-Login: Ptival
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/coq-extensible-records/default.nix b/pkgs/development/coq-modules/coq-extensible-records/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    sha256 = "031yiwsy7zkm9nr0nk5cj3h069bjkymc6z5fx84q4l1n9xqp1ysq";
> +  };
> +
> +  buildInputs = [ coq ];
> +  enableParallelBuilding = false;
> +
> +  installPhase = ''
> +    make Makefile.coq

Yeah, `all` points to some weird targets like `example`. I changed it to `make` instead, it does not matter much and we might as well.
