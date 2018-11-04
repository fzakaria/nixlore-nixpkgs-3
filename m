From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildDunePackage: add support function and use it in a few packages
Date: Sun, 04 Nov 2018 09:49:56 +0000
Message-ID: <49684.rc230580285@nixpkgs.nixlore.dev>
In-Reply-To: <49684.rc230568566@nixpkgs.nixlore.dev>
References: <49684@nixpkgs.nixlore.dev> <49684.rc230568566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49684#discussion_r230580285
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/ocaml/dune.nix b/pkgs/build-support/ocaml/dune.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> + rev = if src ? rev then src.rev else version;
> +in
> +{
> +  src = fetchurl {
> +    url =
> +      if src ? dune-release && src.dune-release then
> +        "${github-repo-url}/releases/download/${rev}/${pname}-${version}.tbz"

This is when both dune-release and github-owner are defined. You can also specify dune-release with another src.
