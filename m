From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] kbfs service: init
Date: Wed, 17 May 2017 15:59:25 +0000
Message-ID: <25610.rc117043098@nixpkgs.nixlore.dev>
In-Reply-To: <25610.patch.90c0f767630a@nixpkgs.nixlore.dev>
References: <25610@nixpkgs.nixlore.dev> <25610.patch.90c0f767630a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25610#discussion_r117043098
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/kbfs.nix b/nixos/modules/services/network-filesystems/kbfs.nix
> @@ -0,0 +1,80 @@
> [...]
> +  config = mkIf cfg.enable {
> +
> +    systemd.user.services.kbfs = {
> +      description = "Keybase File System";
> +      requires = [ "keybase.service" ];
> +      path = [ "/run/wrappers" ];
> +      preStart = ''
> +      ${optionalString cfg.createMountPoint

Ref my note above about the mountpoint, we cannot use ```preStart``` and ```postStop``` scripts any longer because they don't know anything about ```%h``` or ```%t``` which we might use to specify the mount point. Should be ```ExecStartPre``` inside ```serviceConfig```.
