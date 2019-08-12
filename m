From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] make-options-doc: expose Nix set and add asciidoc variant
Date: Mon, 12 Aug 2019 08:16:41 +0000
Message-ID: <66436.rc312815518@nixpkgs.nixlore.dev>
In-Reply-To: <66436.rc312751110@nixpkgs.nixlore.dev>
References: <66436@nixpkgs.nixlore.dev> <66436.rc312751110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66436#discussion_r312815518
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-options-doc/default.nix b/nixos/lib/make-options-doc/default.nix
> @@ -88,8 +88,49 @@ let
> [...]
>  
> +  optionsNix = builtins.listToAttrs (map (o: { name = o.name; value = removeAttrs o ["name" "visible" "internal"]; }) optionsList);
> +
> +  # TODO: declarations: link to github
> +  singleAsciiDoc = name: value: ''
> +    == ${name}
> +
> +    ${value.description}

It is a start, but it's only really useful outside of nixpkgs and partially inside nixpkgs.

> Everything else can be built on top of outside of Nixpkgs.

Nixpkgs is supposed to be the central Nix packaging repo and since Hydra doesn't allow IFD, there's little choice here. Flakes will make it easier, but as of today in order to distribute reusable Nix code, nixpkgs is the only sane place.

Think of it this way: if we never challenge docbook tooling, we'll be stuck with it forever. Some might like this, but why kill the efforts of those that don't?
