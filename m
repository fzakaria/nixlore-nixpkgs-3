From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] make-options-doc: expose Nix set and add asciidoc variant
Date: Sun, 11 Aug 2019 21:41:41 +0000
Message-ID: <66436.rc312755394@nixpkgs.nixlore.dev>
In-Reply-To: <66436.rc312751110@nixpkgs.nixlore.dev>
References: <66436@nixpkgs.nixlore.dev> <66436.rc312751110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66436#discussion_r312755394
X-GitHub-Login: danbst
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

okay, so it was not clear that this is not a start if asciidocization, but just a helper function for modules written outside of Nixpkgs. And nobody should really try to use this against default Nixos modules.

And really, only `optionsNix` has to be exposed here. Everything else can be built on top of outside of Nixpkgs. This asciidoc variant is more of an example, but a useful example.
