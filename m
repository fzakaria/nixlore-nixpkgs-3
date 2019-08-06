From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] OCaml build support: add oasis build system
Date: Tue, 06 Aug 2019 16:17:50 +0000
Message-ID: <65715.rc311153512@nixpkgs.nixlore.dev>
In-Reply-To: <65715.patch.b1f0e3ebc55e@nixpkgs.nixlore.dev>
References: <65715@nixpkgs.nixlore.dev> <65715.patch.b1f0e3ebc55e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65715#discussion_r311153512
X-GitHub-Login: vbgl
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

What’s the purpose of this hook?
