From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] modular-services: add user creation/spec support
Date: Wed, 30 Dec 2026 13:07:27 +0000
Message-ID: <579760.rc5098351267@nixpkgs.nixlore.dev>
In-Reply-To: <579760.rc4722891936@nixpkgs.nixlore.dev>
References: <579760@nixpkgs.nixlore.dev> <579760.rc4722891936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579760#discussion_r5098351267
X-GitHub-Login: roberth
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

> what would break with my idea

One of the use cases is where someone implements a group of services that's meant to be portable, where each service gets its own user. That would work equally well with your proposal on NixOS, but not in some other environments, for instance in a distributed system, where "same user" would translate to something like "these two services share files and need to run as the same user id on the same host", without necessarily specifying what that user or user id is.
When the user or user id is not specified in the `identity` value, the integration logic for the distributed system can not tell the identities apart.
A nominal reference (as implemented) can always be told apart.
The separate `sameUser` option also means that the `identity` "namespace" remains somewhat open for extension, as a new option won't get copied around in a way that might not be intended by whoever wrote `"= foo.identity"`.
