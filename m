From: "bew" <bew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] modular-services: add user creation/spec support
Date: Fri, 27 Nov 2026 19:10:14 +0000
Message-ID: <579760.rc4722919299@nixpkgs.nixlore.dev>
In-Reply-To: <579760.patch.4f9a8f8a1ed3@nixpkgs.nixlore.dev>
References: <579760@nixpkgs.nixlore.dev> <579760.patch.4f9a8f8a1ed3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579760#discussion_r4722919299
X-GitHub-Login: bew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261127191014.Q8Xnw2-c4t7QX0Pj_5gQe7e5oiCtd_jaHVjdz1n4jYk@z>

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

I think the example would be more useful if it was self contained, so if you defined identity.user on foo (or at a higher level)

for example we could do (using the `identity` direct reference from my earlier comment):
```nix
# my-composite-service.nix
{ config, ... }: {
  identity.user = "my-app-user"; # define the user once, for my-app & its services
  services.foo = {
    imports = [ ./foo.nix ];
    identity = config.identity; # use the same identity as the whole app
  };
  services.bar = {
    imports = [ ./bar.nix ];
    identity = config.services.foo.identity; # couple the user for bar to the user for foo
  };
}
```
