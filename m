From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration-ng: handle units loaded from outside /etc
Date: Fri, 25 Dec 2026 20:22:40 +0000
Message-ID: <595537.rc5056969808@nixpkgs.nixlore.dev>
In-Reply-To: <595537.patch.8db0caee7429@nixpkgs.nixlore.dev>
References: <595537@nixpkgs.nixlore.dev> <595537.patch.8db0caee7429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595537#discussion_r5056969808
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/switch-test.nix b/nixos/tests/switch-test.nix
> @@ -818,6 +818,48 @@ in
>                systemd.user.services.migrated.restartIfChanged = false;
>              };
>  
> +            # systemd adds the resolved path of every unit directory to its search
> +            # path, so a profile whose share/systemd/user is a symlink adds that
> +            # store path. A unit symlink in /etc/systemd/user that resolves to a file
> +            # of the same name in such a directory is ignored as a self-alias.

This is a bit too abstract, I fail to understand. "The same name" being the unit name, foobar.service? Maybe it's more understandable if you use an actual example here?
