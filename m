From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] kbfs service: init
Date: Thu, 11 May 2017 10:56:40 +0000
Message-ID: <25610.rc115961088@nixpkgs.nixlore.dev>
In-Reply-To: <25610.rc115897067@nixpkgs.nixlore.dev>
References: <25610@nixpkgs.nixlore.dev> <25610.rc115897067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25610#discussion_r115961088
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/kbfs.nix b/nixos/modules/services/network-filesystems/kbfs.nix
> @@ -0,0 +1,79 @@
> [...]
> +    systemd.user.services.kbfs = {
> +      description = "Keybase File System";
> +      path = [ "/run/wrappers" ];
> +      preStart = ''
> +      ${optionalString cfg.createMountPoint
> +      "test -d ${cfg.mountPoint} || mkdir -p ${cfg.mountPoint}"
> +      }'';
> +      postStop = "fusermount -u ${cfg.mountPoint}";

I have tested it but it was using ```ExecStopPost``` instead of postStop and all the ```ExecXXXX``` require full paths. Sorry about the confusion.
