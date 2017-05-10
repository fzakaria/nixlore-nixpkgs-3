From: "cmacrae" <cmacrae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] kbfs service: init
Date: Wed, 10 May 2017 05:49:53 +0000
Message-ID: <25610.rc115657912@nixpkgs.nixlore.dev>
In-Reply-To: <25610.rc115612036@nixpkgs.nixlore.dev>
References: <25610@nixpkgs.nixlore.dev> <25610.rc115612036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25610#discussion_r115657912
X-GitHub-Login: cmacrae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/kbfs.nix b/nixos/modules/services/network-filesystems/kbfs.nix
> @@ -0,0 +1,79 @@
> [...]
> +      preStart = ''
> +      ${optionalString cfg.createMountPoint
> +      "test -d ${cfg.mountPoint} || mkdir -p ${cfg.mountPoint}"
> +      }'';
> +      postStop = "fusermount -u ${cfg.mountPoint}";
> +      serviceConfig = {
> +        ExecStart = "${cfg.package}/bin/kbfsfuse ${toString cfg.extraFlags} ${cfg.mountPoint}";
> +        RestartSec = 3;

I sometimes found that `fusermount` would not have executed cleanly without this. Though, it was intermittent (sometimes it worked fine) - can do some thorough testing without this. If it seems fine, I'll just remove it.
