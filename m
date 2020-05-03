From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doas: init
Date: Sun, 03 May 2020 00:17:54 +0000
Message-ID: <86488.rc419025351@nixpkgs.nixlore.dev>
In-Reply-To: <86488.patch.446fb0097af6@nixpkgs.nixlore.dev>
References: <86488@nixpkgs.nixlore.dev> <86488.patch.446fb0097af6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86488#discussion_r419025351
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/doas.nix b/nixos/modules/security/doas.nix
> @@ -0,0 +1,259 @@
> [...]
> +        [
> +          # Allow execution of any command by all users in group doas,
> +          # requiring a password.
> +          { groups = [ "doas" ]; noPass = false; }
> +
> +          # Allow execution of "/home/root/secret.sh" by user `backup`, `database`
> +          # and the group with GID `1006` without a password.
> +          { users = [ "backup" "database" ]; groups = [ 1006 ];

Maybe clarify in the comment whether this applies to the union or intersection of users and groups constraints (in friendlier words)
