From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] corosync: 2.4.1 -> 2.4.2
Date: Mon, 05 Dec 2016 11:22:53 +0000
Message-ID: <20916.rc90845968@nixpkgs.nixlore.dev>
In-Reply-To: <20916.patch.f1cd1b4054fb@nixpkgs.nixlore.dev>
References: <20916@nixpkgs.nixlore.dev> <20916.patch.f1cd1b4054fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20916#discussion_r90845968
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/corosync/default.nix b/pkgs/servers/corosync/default.nix
> @@ -1,50 +1,61 @@
> [...]
> -, librdmacm ? null, libibverbs ? null
> -, libstatgrab ? null
> -, net_snmp ? null
> +, dbus, librdmacm, libibverbs, libstatgrab, net_snmp
> +, enableDbus ? false
> +, enableInfiniBandRdma ? false
> +, enableMonitoring ? false
> +, enableSnmp ? false

You can also enable features by default, if you think they are interesting for the general user of this package.
