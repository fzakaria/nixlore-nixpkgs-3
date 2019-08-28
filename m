From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/isync: init
Date: Wed, 28 Aug 2019 08:04:16 +0000
Message-ID: <58088.rc318443256@nixpkgs.nixlore.dev>
In-Reply-To: <58088.rc312319074@nixpkgs.nixlore.dev>
References: <58088@nixpkgs.nixlore.dev> <58088.rc312319074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58088#discussion_r318443256
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/isync.nix b/nixos/modules/services/mail/isync.nix
> @@ -0,0 +1,72 @@
> [...]
> +  };
> +  config = mkIf (cfg.enable || cfg.install) {
> +    systemd.user.services.isync = {
> +      description = "Isync: a software to dispose your mailbox(es) as a local Maildir(s)";
> +      serviceConfig = {
> +        Type      = "oneshot";
> +        ExecStart = "${cfg.package}/bin/mbsync -Va";
> +        TimeoutStartSec = cfg.timeoutStartSec;

It's a systemd user service (`systemd.user.services`, the additional `user` is unfortunately easy to miss), therefore it already runs as the "current" user instead of root. `DynamicUser` doesn't work as it needs to run as the user that's synchronizing the mailbox to access the home directory..
