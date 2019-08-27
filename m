From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] WIP: update mailman to version 3.2.2
Date: Tue, 27 Aug 2019 19:26:08 +0000
Message-ID: <67461.rc318255968@nixpkgs.nixlore.dev>
In-Reply-To: <67461.patch.17442edb4683@nixpkgs.nixlore.dev>
References: <67461@nixpkgs.nixlore.dev> <67461.patch.17442edb4683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67461#discussion_r318255968
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/mailman.nix b/nixos/modules/services/mail/mailman.nix
> @@ -0,0 +1,120 @@
> [...]
> +      owner_request_special = "no";
> +    };
> +
> +    systemd.services.mailman = {
> +      description = "GNU Mailman Master Process";
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      preStart = "install -d -o mailman -g mailman -m 750 /var/lib/mailman";

Use systemd's `StateDirectory = "mailman"` instead to set this up, then you can remove `PermissionsStartOnly` (see https://github.com/NixOS/nixpkgs/pull/56265)
