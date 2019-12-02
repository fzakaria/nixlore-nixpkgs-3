From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ocamlPackages.irmin: init at 1.4.0
Date: Mon, 02 Dec 2019 08:39:42 +0000
Message-ID: <74818.rc352470211@nixpkgs.nixlore.dev>
In-Reply-To: <74818.patch.c5298c943eb3@nixpkgs.nixlore.dev>
References: <74818@nixpkgs.nixlore.dev> <74818.patch.c5298c943eb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74818#discussion_r352470211
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/irmin/default.nix b/pkgs/development/ocaml-modules/irmin/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  doCheck = true;
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/mirage/irmin;
> +    description = "Irmin, a distributed database that follows the same design principles as Git";
> +    license = licenses.isc;
> +    inherit (ocaml.meta) platforms;

This line is not needed: `buildDunePackage` sets the `meta.platforms` attribute to that value.
