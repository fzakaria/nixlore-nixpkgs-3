From: "xplat" <xplat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opam: 1.2.2 -> 2.0.0
Date: Sat, 01 Sep 2018 21:36:56 +0000
Message-ID: <45806.rc214523562@nixpkgs.nixlore.dev>
In-Reply-To: <45806.rc214521066@nixpkgs.nixlore.dev>
References: <45806@nixpkgs.nixlore.dev> <45806.rc214521066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45806#discussion_r214523562
X-GitHub-Login: xplat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ocaml/opam/default.nix b/pkgs/development/tools/ocaml/opam/default.nix
> @@ -1,83 +1,105 @@
> [...]
>    # change argv0 to "opam" as a workaround for
>    # https://github.com/ocaml/opam/issues/2142
>    postInstall = ''
>      mv $out/bin/opam $out/bin/.opam-wrapped
>      makeWrapper $out/bin/.opam-wrapped $out/bin/opam \
>        --argv0 "opam" \
> -      --suffix PATH : ${aspcud}/bin:${unzip}/bin:${curl}/bin
> +      --suffix PATH : ${aspcud}/bin:${unzip}/bin:${curl}/bin:${lib.optionalString stdenv.isLinux "${bubblewrap}/bin:"}${getconf}/bin

As I've never tried using opam without aspcud installed I don't know if it might require configuration, so if possible I'd like to leave that for a separate patch.
