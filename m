From: "montag451" <montag451@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] corosync: 2.4.1 -> 2.4.2
Date: Mon, 05 Dec 2016 15:24:05 +0000
Message-ID: <20916.rc90885759@nixpkgs.nixlore.dev>
In-Reply-To: <20916.rc90845968@nixpkgs.nixlore.dev>
References: <20916@nixpkgs.nixlore.dev> <20916.rc90845968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20916#discussion_r90885759
X-GitHub-Login: montag451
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

To be honest I don't really know which features should be enabled by default. The only thing I know is that I don't use these features myself :)
