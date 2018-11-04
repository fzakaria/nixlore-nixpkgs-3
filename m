From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildDunePackage: add support function and use it in a few packages
Date: Sun, 04 Nov 2018 09:42:56 +0000
Message-ID: <49684.rc230580143@nixpkgs.nixlore.dev>
In-Reply-To: <49684.patch.794158fcd54b@nixpkgs.nixlore.dev>
References: <49684@nixpkgs.nixlore.dev> <49684.patch.794158fcd54b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49684#discussion_r230580143
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/angstrom/default.nix b/pkgs/development/ocaml-modules/angstrom/default.nix
> @@ -1,37 +1,25 @@
> [...]
> -    homepage = https://github.com/inhabitedtype/angstrom;
> +  meta = with stdenv.lib; {
>      description = "OCaml parser combinators built for speed and memory efficiency";
> -    license = stdenv.lib.licenses.bsd3;
> -    maintainers = with stdenv.lib.maintainers; [ sternenseemann ];
> -    inherit (ocaml.meta) platforms;
> +    license = licenses.bsd3;
> +    maintainers = maintainers.sternenseemann;

Shouldn’t the list of maintainers be a list?
