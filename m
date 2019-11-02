From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/ceph: run unprivileged, use state directories, handle non-initialized clusters without config switch
Date: Sat, 02 Nov 2019 23:20:23 +0000
Message-ID: <72603.rc341829371@nixpkgs.nixlore.dev>
In-Reply-To: <72603.rc341827983@nixpkgs.nixlore.dev>
References: <72603@nixpkgs.nixlore.dev> <72603.rc341827983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72603#discussion_r341829371
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/ceph.nix b/nixos/modules/services/network-filesystems/ceph.nix
> @@ -401,7 +400,13 @@ in
> [...]
>        "d /run/ceph 0770 ceph ceph -"
> -    ];
> +      "d /var/lib/ceph - ceph ceph - -"]
> +    ++ optionals cfg.mgr.enable [ "d /var/lib/ceph/mgr - ceph ceph - -"]
> +    ++ optionals cfg.mon.enable [ "d /var/lib/ceph/mon - ceph ceph - -"]
> +    ++ optionals cfg.osd.enable [ "d /var/lib/ceph/osd - ceph ceph - -"]
> +    ++ (map (daemonName: "d /var/lib/ceph/mgr/${cfg.global.clusterName}-${daemonName} - ceph ceph - -") cfg.mgr.daemons)
> +    ++ (map (daemonName: "d /var/lib/ceph/osd/${cfg.global.clusterName}-${daemonName} - ceph ceph - -") cfg.osd.daemons);

These are somewhat redundant with the `StateDirectory` directives in the individual units, which should be created by systemd when starting the units.

However, as some work needs to be done to initialize the cluster before these units can be started, just relying on `StateDirectory` isn't enough, as the initialization tools would fail otherwise.

I didn't want to duplicate everything from `StateDirectory` - happy for better suggestions w.r.t. cluster initialization.
