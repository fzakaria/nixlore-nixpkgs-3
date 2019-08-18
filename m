From: "StillerHarpo" <StillerHarpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/isync: init
Date: Sun, 18 Aug 2019 09:19:19 +0000
Message-ID: <58088.rc314975990@nixpkgs.nixlore.dev>
In-Reply-To: <58088.rc312319074@nixpkgs.nixlore.dev>
References: <58088@nixpkgs.nixlore.dev> <58088.rc312319074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58088#discussion_r314975990
X-GitHub-Login: StillerHarpo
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

with `DynamicUser = true;" produces ther error
`isync.service: Failed at step USER spawning /nix/store/bwfv5j8x9fbxnn5hy4y50yink1vn6hkz-isync-1.3.0/bin/>
