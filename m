From: "carlosdagos" <carlosdagos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ezxmlm: init at 1.0.2
Date: Sat, 06 Oct 2018 07:42:55 +0000
Message-ID: <47904.rc223175049@nixpkgs.nixlore.dev>
In-Reply-To: <47904.rc223075839@nixpkgs.nixlore.dev>
References: <47904@nixpkgs.nixlore.dev> <47904.rc223075839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47904#discussion_r223175049
X-GitHub-Login: carlosdagos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ezxmlm/default.nix b/pkgs/development/ocaml-modules/ezxmlm/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  name = "ocaml${ocaml.version}-ezxmlm-${version}";
> +
> +  src = fetchFromGitHub {
> +    owner = "avsm";
> +    repo = "ezxmlm";
> +    rev = "v${version}";
> +    sha256 = "1dgr61f0hymywikn67inq908x5adrzl3fjx3v14l9k46x7kkacl9";
> +  };

Tried using this and it [requires](https://github.com/avsm/ezxmlm/blob/master/pkg/pkg.ml#L3) [`topkg-jbuilder`](https://github.com/samoht/topkg-jbuilder), which I don't think is currently available in nixpkgs. Don't know if I'm missing something though :)
