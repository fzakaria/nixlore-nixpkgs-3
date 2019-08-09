From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/isync: init
Date: Fri, 09 Aug 2019 03:34:38 +0000
Message-ID: <58088.rc312318802@nixpkgs.nixlore.dev>
In-Reply-To: <58088.patch.4e25ace5b1a2@nixpkgs.nixlore.dev>
References: <58088@nixpkgs.nixlore.dev> <58088.patch.4e25ace5b1a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58088#discussion_r312318802
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/isync.nix b/nixos/modules/services/mail/isync.nix
> @@ -0,0 +1,72 @@
> [...]
> +        The service must be manually started for each user with
> +        "systemctl --user start isync" or globally through
> +        <varname>services.isync.enable</varname>.
> +      '';
> +    };
> +
> +    package = mkOption {
> +      type = types.package;

Personally I prefer only having such options when there's a reason for it, e.g. there's an alternate version or so, but people have mixed opinions on this, see https://github.com/NixOS/nixpkgs/issues/50476
