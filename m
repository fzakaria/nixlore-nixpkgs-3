From: "bew" <bew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] modular-services: add user creation/spec support
Date: Fri, 04 Dec 2026 18:08:44 +0000
Message-ID: <579760.rc4803853360@nixpkgs.nixlore.dev>
In-Reply-To: <579760.patch.b893283acb0e@nixpkgs.nixlore.dev>
References: <579760@nixpkgs.nixlore.dev> <579760.patch.b893283acb0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579760#discussion_r4803853360
X-GitHub-Login: bew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261204180844.eRhRfn-uGIBDdCasN9ZAHxX5vUgRrmMJ-khHsgMEeNM@z>

> diff --git a/nixos/doc/manual/development/modular-services.md b/nixos/doc/manual/development/modular-services.md
> @@ -78,6 +78,83 @@ This can be achieved in two ways:
> [...]
>  
> +## Identity {#modular-service-identity}
> +
> +Modular services have `identity.*` options for running a service as a specific user or group.
> +The option values are *requests*: on platforms that support users, the service manager resolves them to the real values (the user name, its uid, and groups) when the values are read; on platforms without user support, they resolve to `null`.
> +
> +By default, each service gets its own user on platforms that support users.
> +The user's name is derived from the service's attribute path, and the uid/gid is allocated by the platform (e.g. NixOS picks a free uid at activation).

> The user's name is derived from the service's attribute path

only looking at this doc, I don't understand what this mean..
I think it wouldn't hurt to have a small example 🤔
