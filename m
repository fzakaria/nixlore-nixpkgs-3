From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden_rs: init at 1.8.0
Date: Tue, 23 Apr 2019 11:56:35 +0000
Message-ID: <55413.rc277639984@nixpkgs.nixlore.dev>
In-Reply-To: <55413.rc277510905@nixpkgs.nixlore.dev>
References: <55413@nixpkgs.nixlore.dev> <55413.rc277510905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55413#discussion_r277639984
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/bitwarden_rs/default.nix b/nixos/modules/services/security/bitwarden_rs/default.nix
> @@ -0,0 +1,177 @@
> [...]
> +      description = ''
> +        Group under which ${description} runs.
> +      '';
> +    };
> +
> +    dataFolder = mkOption {
> +      type = str;
> +      default = "/var/lib/bitwarden_rs";

I would also ask you to question if the flexibility of a `dataDir` is really required or not. Having this option really works against systemd and adds complication for something the user can take care of with symlinks if *really* necessary.

See https://github.com/NixOS/nixpkgs/pull/60019#discussion_r277558120 for more discussion.
