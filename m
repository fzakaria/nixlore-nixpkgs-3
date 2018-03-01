From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/ceph: Add a service module that enables the configuration of ceph through nixos
Date: Thu, 01 Mar 2018 00:08:27 +0000
Message-ID: <35299.rc171427702@nixpkgs.nixlore.dev>
In-Reply-To: <35299.patch.8b089f83109b@nixpkgs.nixlore.dev>
References: <35299@nixpkgs.nixlore.dev> <35299.patch.8b089f83109b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35299#discussion_r171427702
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/ceph.nix b/nixos/modules/services/network-filesystems/ceph.nix
> @@ -0,0 +1,371 @@
> [...]
> +    partOf = [ "ceph-${daemonType}.target" ];
> +    wantedBy = [ "ceph-${daemonType}.target" ];
> +
> +    serviceConfig = {
> +      LimitNOFILE = 1048576;
> +      LimitNPROC = 1048576;
> +      Environment = "CLUSTER=${clusterName}";
> +      ExecReload = "/bin/kill -HUP $MAINPID";

should be `${coreutils}/bin/kill -HUP  $MAINPID`
