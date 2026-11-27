From: "bew" <bew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] modular-services: add user creation/spec support
Date: Fri, 27 Nov 2026 18:54:57 +0000
Message-ID: <579760.rc4722814620@nixpkgs.nixlore.dev>
In-Reply-To: <579760.patch.4f9a8f8a1ed3@nixpkgs.nixlore.dev>
References: <579760@nixpkgs.nixlore.dev> <579760.patch.4f9a8f8a1ed3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579760#discussion_r4722814620
X-GitHub-Login: bew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261127185457.hRqE-cEgWPkRcK4pRDWJLN7h3j5ubjCfIajS4dIsCvw@z>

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

it's unclear what example-2 is in this example (is it another toplevel app? Another 'component' in the current app?)
We could refer to `config.services.api` (and define it) instead to make the example self-contained?
