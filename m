From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] make-options-doc: expose Nix set and add asciidoc variant
Date: Sun, 11 Aug 2019 21:06:47 +0000
Message-ID: <66436.rc312754314@nixpkgs.nixlore.dev>
In-Reply-To: <66436.rc312751110@nixpkgs.nixlore.dev>
References: <66436@nixpkgs.nixlore.dev> <66436.rc312751110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66436#discussion_r312754314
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

We'll need to process those, but this is a good start for options outside of nixos (I don't expect asciidoc to be used in nixos).
