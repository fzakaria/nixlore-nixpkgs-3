From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Freeform modules
Date: Wed, 05 Aug 2020 10:07:16 +0000
Message-ID: <82743.rc465617425@nixpkgs.nixlore.dev>
In-Reply-To: <82743.patch.25d75155f39d@nixpkgs.nixlore.dev>
References: <82743@nixpkgs.nixlore.dev> <82743.patch.25d75155f39d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82743#discussion_r465617425
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/freeform-modules.xml b/nixos/doc/manual/development/freeform-modules.xml
> @@ -0,0 +1,69 @@
> [...]
> + <programlisting>
> +{ lib, config, ... }: {
> +
> +  options.settings = lib.mkOption {
> +    default = {};
> +    type = lib.types.submodule {
> +
> +      config._module.freeformType = with lib.types; attrsOf str;

```suggestion
      freeformType = with lib.types; attrsOf str;
```

Can we add syntax sugar like this? Besides being a bit cryptic, it's kind of in the wrong part of the module syntax.

(This suggestion applies to other mentions of `_module.freeformType` as well of course)
