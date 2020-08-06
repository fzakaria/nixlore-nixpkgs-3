From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Freeform modules
Date: Thu, 06 Aug 2020 14:40:28 +0000
Message-ID: <82743.rc466462503@nixpkgs.nixlore.dev>
In-Reply-To: <82743.rc465617425@nixpkgs.nixlore.dev>
References: <82743@nixpkgs.nixlore.dev> <82743.rc465617425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82743#discussion_r466462503
X-GitHub-Login: infinisil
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

I haven't considered this yet. I don't see an immediate problem with it, other than it making the implementation a bit more involved. I'll give it some thought
