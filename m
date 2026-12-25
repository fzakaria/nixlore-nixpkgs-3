From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] modular-services: add user creation/spec support
Date: Fri, 25 Dec 2026 16:28:49 +0000
Message-ID: <579760.rc5056048371@nixpkgs.nixlore.dev>
In-Reply-To: <579760.rc4722919299@nixpkgs.nixlore.dev>
References: <579760@nixpkgs.nixlore.dev> <579760.rc4722919299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579760#discussion_r5056048371
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/modular-services.md b/nixos/doc/manual/development/modular-services.md
> @@ -78,6 +78,83 @@ This can be achieved in two ways:
> [...]
> +# my-composite-service.nix
> +{ config, ... }: {
> +  services.foo = {
> +    imports = [ ./foo.nix ];
> +  };
> +  services.bar = {
> +    imports = [ ./bar.nix ];
> +    identity.sameUser = config.services.foo;

> I think the example would be more useful if it was self contained, so if you defined identity.user on foo (or at a higher level)

I like the idea, however just how due to the logic hooked up to the individual services, I don't know if this is possible.
