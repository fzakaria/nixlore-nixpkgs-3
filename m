From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] matrix-synapse: 0.34.1.1 -> 0.99.0
Date: Wed, 06 Feb 2019 15:06:14 +0000
Message-ID: <55320.rc254307909@nixpkgs.nixlore.dev>
In-Reply-To: <55320.patch.524e26c69a21@nixpkgs.nixlore.dev>
References: <55320@nixpkgs.nixlore.dev> <55320.patch.524e26c69a21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55320#discussion_r254307909
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-synapse.nix b/nixos/modules/services/misc/matrix-synapse.nix
> @@ -651,12 +651,16 @@ in {
> [...]
> +    in
> +    {
>        description = "Synapse Matrix homeserver";
>        after = [ "network.target" "postgresql.service" ];
>        wantedBy = [ "multi-user.target" ];
>        preStart = ''
> -        ${cfg.package}/bin/homeserver \
> +        ${python}/bin/python -m synapse.app.homeserver \

```suggestion
        ${python.interpreter} -m synapse.app.homeserver \
```
