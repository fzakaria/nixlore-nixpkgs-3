From: "bew" <bew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] modular-services: add user creation/spec support
Date: Fri, 27 Nov 2026 19:35:12 +0000
Message-ID: <579760.rc4723078584@nixpkgs.nixlore.dev>
In-Reply-To: <579760.patch.4c8b422e00dd@nixpkgs.nixlore.dev>
References: <579760@nixpkgs.nixlore.dev> <579760.patch.4c8b422e00dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579760#discussion_r4723078584
X-GitHub-Login: bew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261127193512.aTLFbBJwMIepgxzDLD7O3Hy930aloUP9KC_kSCjMNmo@z>

> diff --git a/nixos/doc/manual/development/modular-services.md b/nixos/doc/manual/development/modular-services.md
> @@ -78,6 +78,83 @@ This can be achieved in two ways:
> [...]
> +  services.bar = {
> +    imports = [ ./bar.nix ];
> +    identity.sameUser = config.services.foo;
> +  };
> +}
> +```
> +
> +This works because the service manager (here: NixOS's systemd integration, `nixos/modules/system/service/systemd/identity.nix`) injects a built-in, read-only `absoluteServicePath` option on every service, turning each service configuration into a referenceable handle.

I'd prefer to avoid mentioning systemd specific impl details here at modular service doc level 🤔
It's supposed to be systemd agnostic
