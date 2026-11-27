From: "bew" <bew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] modular-services: add user creation/spec support
Date: Fri, 27 Nov 2026 19:06:04 +0000
Message-ID: <579760.rc4722891936@nixpkgs.nixlore.dev>
In-Reply-To: <579760.patch.4c8b422e00dd@nixpkgs.nixlore.dev>
References: <579760@nixpkgs.nixlore.dev> <579760.patch.4c8b422e00dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579760#discussion_r4722891936
X-GitHub-Login: bew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261127190604.h_9IjewyCmcIfba8UUiDhhWYsjd6xks5-PDFtfnhmvQ@z>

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

idea: instead of having a separate `identity.sameUser` option, shouldn't the subservice do `identity = config.identity` or `identity = config.services.api.identity` ?

(I do like the idea of service references, but I'm not sure why we'd use that here 🤔)
