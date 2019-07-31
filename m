From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Prebuild /etc/passwd and /etc/group if possible
Date: Wed, 31 Jul 2019 20:26:52 +0000
Message-ID: <64594.rc309415805@nixpkgs.nixlore.dev>
In-Reply-To: <64594.patch.0cb6e30db4b0@nixpkgs.nixlore.dev>
References: <64594@nixpkgs.nixlore.dev> <64594.patch.0cb6e30db4b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64594#discussion_r309415805
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -528,32 +563,117 @@ in {
> [...]
> +    );
> +
> +    # As long as /etc/shadow is only readable by root, it's at least as secure
> +    # as all the passwords which went into it, no matter how we construct it.
> +    # TODO: make this a systemd service wantedBy/before nss-user-lookup.target
> +    # because neither activation scripts nor systemd need to check passwords
> +    # but it also needs to run during activation on an already-booted system
> +    system.activationScripts.shadow = stringAfter [ "users" ] (optionalString accountsNeedShadow (

Why after `users`?
