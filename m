From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] OCaml build support: add oasis build system
Date: Tue, 06 Aug 2019 15:21:24 +0000
Message-ID: <65715.rc311124817@nixpkgs.nixlore.dev>
In-Reply-To: <65715.rc310764612@nixpkgs.nixlore.dev>
References: <65715@nixpkgs.nixlore.dev> <65715.rc310764612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65715#discussion_r311124817
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/ocaml/oasis.nix b/pkgs/build-support/ocaml/oasis.nix
> @@ -0,0 +1,31 @@
> +{ buildOcaml, ocaml_oasis }:
> +
> +{ name, version, buildInputs ? [], ...
> +}@args:
> +
> +buildOcaml (args // {

The `buildOcaml` helper function has been introduced for a specific set of libraries (the ones from Jane Street, at version approximately 113.33.xx). These legacy libraries are only available (in nixpkgs) for OCaml 4.02 and are bound to disappear.

Adding new packages that depend on this technical dept just creates a maintenance burden.
