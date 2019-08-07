From: "mgttlinger" <mgttlinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] OCaml build support: add oasis build system
Date: Wed, 07 Aug 2019 04:55:57 +0000
Message-ID: <65715.rc311368315@nixpkgs.nixlore.dev>
In-Reply-To: <65715.rc311153512@nixpkgs.nixlore.dev>
References: <65715@nixpkgs.nixlore.dev> <65715.rc311153512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65715#discussion_r311368315
X-GitHub-Login: mgttlinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/ocaml/oasis.nix b/pkgs/build-support/ocaml/oasis.nix
> @@ -28,4 +42,11 @@ buildOcaml (args // {
>      prefix=$OCAMLFIND_DESTDIR ocaml setup.ml -install
>      runHook postInstall
>    '';
> +
> +  setupHook = if setupHook == null && hasSharedObjects

Not sure to be honest. Added it because `buildOcaml` had it and I assumed the folks that wrote that had their reasons for having it. But I suppose if it turns out that it is needed (not in my uses so far) people can just send a PR and add it.
