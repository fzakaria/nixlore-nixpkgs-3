From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildDunePackage: add support function and use it in a few packages
Date: Sun, 04 Nov 2018 09:49:03 +0000
Message-ID: <49684.rc230580262@nixpkgs.nixlore.dev>
In-Reply-To: <49684.rc230568354@nixpkgs.nixlore.dev>
References: <49684@nixpkgs.nixlore.dev> <49684.rc230568354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49684#discussion_r230580262
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/ocaml/dune.nix b/pkgs/build-support/ocaml/dune.nix
> @@ -0,0 +1,51 @@
> [...]
> +let
> + github-repo-url =
> +  "https://github.com/${src.github-owner}/${if src ? repo then src.repo else pname}";
> +
> + rev = if src ? rev then src.rev else version;
> +in
> +{
> +  src = fetchurl {

How so? If you use `github-owner` you can just change this value. If you want to not use github-fetching you can just use another src like always.
