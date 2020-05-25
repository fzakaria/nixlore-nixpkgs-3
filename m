From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.curly: init at 2019-11-14
Date: Mon, 25 May 2020 05:13:40 +0000
Message-ID: <88463.rc429734015@nixpkgs.nixlore.dev>
In-Reply-To: <88463.patch.9fd04e7abe98@nixpkgs.nixlore.dev>
References: <88463@nixpkgs.nixlore.dev> <88463.patch.9fd04e7abe98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88463#discussion_r429734015
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/curly/default.nix b/pkgs/development/ocaml-modules/curly/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    repo   = pname;
> +    rev    = "33a538c89ef8279d4591454a7f699a4183dde5d0";
> +    sha256 = "10pxbvf5xrsajaxrccxh2lqhgp3yaf61z9w03rvb2mq44nc2dggz";
> +  };
> +
> +  propagatedBuildInputs = [ result ];
> +  checkInputs = [ alcotest cohttp-lwt-unix ];
> +  doCheck = true;

You should disable tests for OCaml < 4.05, otherwise the `minimumOCamlVersion` attribute has a strange value.
