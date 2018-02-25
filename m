From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] janeStreet: 0.9.0 -> 0.10.0 [WIP]
Date: Sun, 25 Feb 2018 10:14:13 +0000
Message-ID: <35439.rc170448198@nixpkgs.nixlore.dev>
In-Reply-To: <35439.patch.84adbd0d9849@nixpkgs.nixlore.dev>
References: <35439@nixpkgs.nixlore.dev> <35439.patch.84adbd0d9849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35439#discussion_r170448198
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/janestreet/default.nix b/pkgs/development/ocaml-modules/janestreet/default.nix
> @@ -505,111 +510,119 @@ rec {
> [...]
>    posixat = janePackage {
>      name = "posixat";
> -    hash = "0ak93dyzi6sc6gb0j07fj85b24d8bv6g2hm7jj5xwb39kjwh51jl";
> +    hash = "0dmjzbpbmzl94h4c1gk6k75wglnvk1kqcm4zs4nb9hy2ja8ldl9x";
>      propagatedBuildInputs = [ ppx_sexp_conv ];
>      meta.description = "Binding to the posix *at functions";
> -    meta.broken = lib.versionAtLeast ocaml.version "4.05";
> +    meta.broken = !lib.versionAtLeast ocaml.version "4.05";

This line should be removed.
