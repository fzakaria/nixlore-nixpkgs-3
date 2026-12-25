From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] modular-services: add user creation/spec support
Date: Fri, 25 Dec 2026 15:55:27 +0000
Message-ID: <579760.rc5055898495@nixpkgs.nixlore.dev>
In-Reply-To: <579760.rc4953122619@nixpkgs.nixlore.dev>
References: <579760@nixpkgs.nixlore.dev> <579760.rc4953122619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579760#discussion_r5055898495
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/testers.chapter.md b/doc/build-helpers/testers.chapter.md
> @@ -758,7 +758,9 @@ Notable attributes:
>  
>  Compliance suite for [modular service](https://nixos.org/manual/nixos/unstable/#modular-services) integrations.
>  
> -Tests that a service manager integration correctly handles the portable modular services contract: `process.argv`, sub-services, assertions, and warnings.
> +Tests that a service manager integration correctly handles the portable modular services contract: `process.argv`, sub-services, assertions, warnings, and identity (user/group requests).
> +
> +The identity coverage is probed: services that make no identity requests must resolve to a user name derived from the service's attribute path on platforms that support users, and to `null` everywhere on platforms without user support. When user support is present, the suite checks the default resolution, the pass-through of requests, `identity.sameUser` references and the precedence of requests set on the referencing service, and it runs a service that records the user and group it actually runs as.

> What is "the pass-through of requests"? Maybe missing a noun? Or is "the pass-through" clear as a noun by itself?

I have to look into it a bit more in the codebase, because maybe the right word is "pass-through requests", but I am unsure as a lot of the code I forgot what it does since it has been awhile since I have touched it. 😆

---
Everything else is fixed, apart from that.
