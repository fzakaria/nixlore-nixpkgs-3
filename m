From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] make-options-doc: expose Nix set and add asciidoc variant
Date: Mon, 12 Aug 2019 08:29:20 +0000
Message-ID: <66436.rc312819950@nixpkgs.nixlore.dev>
In-Reply-To: <66436.patch.dcd50c0ea03f@nixpkgs.nixlore.dev>
References: <66436@nixpkgs.nixlore.dev> <66436.patch.dcd50c0ea03f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66436#discussion_r312819950
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-options-doc/default.nix b/nixos/lib/make-options-doc/default.nix
> @@ -88,8 +88,49 @@ let
> [...]
> +
> +    ${value.description}
> +
> +    [discrete]
> +    === details
> +
> +    Type:: ${value.type}
> +    ${ if pkgs.lib.hasAttr "default" value

```suggestion
    ${ if lib.hasAttr "default" value
```
and in other places: "pkgs.lib" => "lib"
