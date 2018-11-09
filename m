From: "krav" <krav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ceph: 12.2.7->13.2.4
Date: Fri, 09 Nov 2018 13:37:34 +0000
Message-ID: <49866.rc232254944@nixpkgs.nixlore.dev>
In-Reply-To: <49866.rc232178414@nixpkgs.nixlore.dev>
References: <49866@nixpkgs.nixlore.dev> <49866.rc232178414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49866#discussion_r232254944
X-GitHub-Login: krav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/ceph.nix b/nixos/modules/services/network-filesystems/ceph.nix
> @@ -313,54 +328,54 @@ in
> [...]
>  
> -    users.users = singleton {
> +    users.extraUsers = singleton {
>        name = "ceph";
>        uid = config.ids.uids.ceph;
>        description = "Ceph daemon user";
> +      group = "ceph";
> +      extraGroups = [ "disk" ];

Most of these `extra`s are caused by debugging while learning NixOS, but this one is needed. As far as I can tell there is no `users.groups`, and auxiliary groups are specified in `users.extraGroups`.

The `osd` daemon needs `disk` permissions as it's the component that accesses disks, which it why it also has `PrivateDevices = "no"` set below. The others will happily run as `ceph:ceph`. I see now that every daemon runs as `ceph:disk`, I'll fix that. (Specifying the `--group <group>` option will drop all other group privileges, so as long as the systemd service starts as `root` I can't see how to make ceph run with both groups).

Thank you for your extensive feedback, I'll make a commit addressing it soon.
