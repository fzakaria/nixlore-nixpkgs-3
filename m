From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix 3 warnings in nixos/tests
Date: Thu, 14 Feb 2019 19:16:53 +0000
Message-ID: <55547.rc256973687@nixpkgs.nixlore.dev>
In-Reply-To: <55547.patch.c0829a0859b3@nixpkgs.nixlore.dev>
References: <55547@nixpkgs.nixlore.dev> <55547.patch.c0829a0859b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55547#discussion_r256973687
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/gitea.nix b/nixos/tests/gitea.nix
> @@ -45,7 +45,7 @@ with pkgs.lib;
>        {
>          services.gitea.enable = true;
>          services.gitea.database.type = "postgres";
> -        services.gitea.database.password = "secret";
> +        services.gitea.database.passwordFile = pkgs.writeText "db-password" "secret";

Not to get into a discussion about the value of the warning itself, but using `writeText` here puts the secret into the Nix store.  While it may do the job of silencing the warning (incorrectly so, IMO) there's a risk that somebody might take this as an example of how to use the service.  I believe the "correct" solution is to point to a file wholly outside the purview of Nix (e.g., `"/var/lib/gitea/secret.key"`).
