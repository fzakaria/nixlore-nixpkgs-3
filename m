From: "bew" <bew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] modular-services: add user creation/spec support
Date: Tue, 15 Dec 2026 13:29:27 +0000
Message-ID: <579760.rc4930159231@nixpkgs.nixlore.dev>
In-Reply-To: <579760.rc4722891936@nixpkgs.nixlore.dev>
References: <579760@nixpkgs.nixlore.dev> <579760.rc4722891936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579760#discussion_r4930159231
X-GitHub-Login: bew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

Hum I don't see what would break with my idea in the case you mentioned 🤔
