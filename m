From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] modular-services: add user creation/spec support
Date: Fri, 25 Dec 2026 16:22:55 +0000
Message-ID: <579760.rc5056025130@nixpkgs.nixlore.dev>
In-Reply-To: <579760.rc4722891936@nixpkgs.nixlore.dev>
References: <579760@nixpkgs.nixlore.dev> <579760.rc4722891936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579760#discussion_r5056025130
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225162255._S0A3N8Yc9vdxj16iJojRdDu8YqBXU5IVezGA2ZFLeE@z>

> diff --git a/nixos/doc/manual/development/modular-services.md b/nixos/doc/manual/development/modular-services.md
> @@ -78,6 +78,83 @@ This can be achieved in two ways:
> [...]
> +
> +```nix
> +{
> +  system.services.my-app = { config, ... }: {
> +    # imports = [ ... ];
> +    services.web = {
> +      # Run the web instance as the worker sub-service's user.
> +      identity.sameUser = config.services.example-2;

I agree with @roberth, I like it being explicit, because it's generally a lot more cleaner and explicit if you want one to be on a specific group, but have the users shared, some examples below.

Current:
```nix
{ config, ... }: {
  services.foo = {
    imports = [ ./foo.nix ];
  };
  services.bar = {
    imports = [ ./bar.nix ];
    identity = {
      group = "bar-bar";
      sameUser = config.services.foo.identity;
    };
  };
}
```

Proposing:
```nix
{ config, ... }: {
  services.foo = {
    imports = [ ./foo.nix ];
  };
  services.bar = {
    imports = [ ./bar.nix ];
    identity = config.services.foo.identity // {
      group = "bar-bar";
    }; 
  };
}
```
