From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/isync: init
Date: Tue, 27 Aug 2019 23:33:52 +0000
Message-ID: <58088.rc318339042@nixpkgs.nixlore.dev>
In-Reply-To: <58088.rc312319074@nixpkgs.nixlore.dev>
References: <58088@nixpkgs.nixlore.dev> <58088.rc312319074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58088#discussion_r318339042
X-GitHub-Login: infinisil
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

Try figuring out why this doesn't work, maybe check what DynamicUser does in `man systemd.exec`, look at the source of isync. It might be a really simple fix.
