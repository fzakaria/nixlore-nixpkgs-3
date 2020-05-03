From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doas: init
Date: Sun, 03 May 2020 02:18:14 +0000
Message-ID: <86488.rc419035326@nixpkgs.nixlore.dev>
In-Reply-To: <86488.rc419025351@nixpkgs.nixlore.dev>
References: <86488@nixpkgs.nixlore.dev> <86488.rc419025351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86488#discussion_r419035326
X-GitHub-Login: cole-h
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

I hope I've made it clearer in my most recent commit. Please take a look, when you have a moment.
