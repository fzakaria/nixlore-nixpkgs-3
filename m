From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.conduit: 1.0.0 -> 1.4.0 and dependencies
Date: Sun, 29 Dec 2019 08:38:46 +0000
Message-ID: <74821.rc361835209@nixpkgs.nixlore.dev>
In-Reply-To: <74821.rc361782129@nixpkgs.nixlore.dev>
References: <74821@nixpkgs.nixlore.dev> <74821.rc361782129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74821#discussion_r361835209
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/macaddr/default.nix b/pkgs/development/ocaml-modules/macaddr/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "mirage";
> +    repo = "ocaml-ipaddr";
> +    rev = "v${version}";
> +    sha256 = "0g7wgfn06z7fhdk4hlblf7b5k2ws56z0l73gk7189p5wvrmbavvx";
> +  };
> +
> +  buildInputs = [ sexplib ];

The `sexplib0` library is packaged under the `sexplib0` attribute. It is different than `sexplib`.
