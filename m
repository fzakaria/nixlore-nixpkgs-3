From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/roundcube: add roundcube module
Date: Wed, 28 Nov 2018 14:34:44 +0000
Message-ID: <48049.rc237107676@nixpkgs.nixlore.dev>
In-Reply-To: <48049.patch.1262a5ca975b@nixpkgs.nixlore.dev>
References: <48049@nixpkgs.nixlore.dev> <48049.patch.1262a5ca975b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48049#discussion_r237107676
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/roundcube.nix b/nixos/modules/services/mail/roundcube.nix
> @@ -0,0 +1,146 @@
> [...]
> +    in {
> +      requires = [ "postgresql.service" ];
> +      after = [ "postgresql.service" ];
> +      wantedBy = [ "multi-user.target" ];
> +      path = [ config.services.postgresql.package ];
> +      script = ''
> +        mkdir -p /var/lib/roundcube
> +        if [ ! -f /var/lib/roundcube/db-created ]; then

Can you document in how the process with a remote postgresql database would look like?

From reading here, role, database and initial schema setup needs to be done manually
