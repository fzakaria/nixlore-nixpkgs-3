From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sympa: init at 6.2.52 + NixOS module
Date: Tue, 06 Aug 2019 00:29:02 +0000
Message-ID: <65397.rc310841091@nixpkgs.nixlore.dev>
In-Reply-To: <65397.rc309779437@nixpkgs.nixlore.dev>
References: <65397@nixpkgs.nixlore.dev> <65397.rc309779437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65397#discussion_r310841091
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/sympa.nix b/nixos/modules/services/mail/sympa.nix
> @@ -0,0 +1,524 @@
> [...]
> +    users.groups =
> +      optional (cfg.group == "sympa")
> +      { name = cfg.group;
> +      };
> +
> +    warnings = optional (cfg.database.password != "")
> +      ''config.services.sympa.database.password will be stored as plaintext
> +        in the Nix store. Use database.passwordFile instead.'';

Works for me. I copied this from `gitea.nix` and it's also in two more files btw.
