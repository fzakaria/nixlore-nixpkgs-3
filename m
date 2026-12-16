From: "trespaul" <trespaul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] modular-services: add user creation/spec support
Date: Wed, 16 Dec 2026 20:56:54 +0000
Message-ID: <579760.rc4953122619@nixpkgs.nixlore.dev>
In-Reply-To: <579760.patch.4f9a8f8a1ed3@nixpkgs.nixlore.dev>
References: <579760@nixpkgs.nixlore.dev> <579760.patch.4f9a8f8a1ed3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579760#discussion_r4953122619
X-GitHub-Login: trespaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216205654.r5n5P0iWmB4wPzFm6YwUSroYnx2XiJO20xlTKw7S1cM@z>

> diff --git a/doc/build-helpers/testers.chapter.md b/doc/build-helpers/testers.chapter.md
> @@ -758,7 +758,9 @@ Notable attributes:
>  
>  Compliance suite for [modular service](https://nixos.org/manual/nixos/unstable/#modular-services) integrations.
>  
> -Tests that a service manager integration correctly handles the portable modular services contract: `process.argv`, sub-services, assertions, and warnings.
> +Tests that a service manager integration correctly handles the portable modular services contract: `process.argv`, sub-services, assertions, warnings, and identity (user/group requests).
> +
> +The identity coverage is probed: services that make no identity requests must resolve to a user name derived from the service's attribute path on platforms that support users, and to `null` everywhere on platforms without user support. When user support is present, the suite checks the default resolution, the pass-through of requests, `identity.sameUser` references and the precedence of requests set on the referencing service, and it runs a service that records the user and group it actually runs as.

Please use one sentence per line.

*username

What is "the pass-through of requests"? Maybe missing a noun? Or is "the pass-through" clear as a noun by itself?

*references, and — consistent Oxford comma
