From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix 3 warnings in nixos/tests
Date: Fri, 15 Feb 2019 09:27:17 +0000
Message-ID: <55547.rc257159354@nixpkgs.nixlore.dev>
In-Reply-To: <55547.rc256973687@nixpkgs.nixlore.dev>
References: <55547@nixpkgs.nixlore.dev> <55547.rc256973687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55547#discussion_r257159354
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

A warning note would be fine, but if we don't care about the underlying issue I suppose we can just merge this as-is (I will note however that if these modules start enforcing the no-secrets-in-store rule properly then I'd expect most of the above to become errors/warnings). 

I generally don't agree that an existing bad practice is reason to add more of the same, but I'm happy to defer to your judgement.
