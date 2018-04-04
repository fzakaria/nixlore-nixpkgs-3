From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beluga: init at 20180403
Date: Wed, 04 Apr 2018 21:27:07 +0000
Message-ID: <38416.rc179288369@nixpkgs.nixlore.dev>
In-Reply-To: <38416.rc179054845@nixpkgs.nixlore.dev>
References: <38416@nixpkgs.nixlore.dev> <38416.rc179054845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38416#discussion_r179288369
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/beluga/default.nix b/pkgs/applications/science/logic/beluga/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  nativeBuildInputs = [ rsync ] ++ (with ocamlPackages; [ findlib ocamlbuild omake ]);
> +
> +  buildInputs = with ocamlPackages; [ ocaml ulex ocaml_extlib ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    rsync -av bin $out/

@Mic92: OK, I've changed it ...
