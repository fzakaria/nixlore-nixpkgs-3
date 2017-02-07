From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openafs: Refactor and introduce server module
Date: Tue, 07 Feb 2017 08:07:32 +0000
Message-ID: <17106.rc99763673@nixpkgs.nixlore.dev>
In-Reply-To: <17106.rc99715064@nixpkgs.nixlore.dev>
References: <17106@nixpkgs.nixlore.dev> <17106.rc99715064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17106#discussion_r99763673
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/openafs-server.nix b/nixos/modules/services/network-filesystems/openafs-server.nix
> @@ -0,0 +1,119 @@
> [...]
> +      mkdir -p /etc/openafs/server
> +      cp -r ${afsConfig}/* /etc/openafs/server #*/
> +    '';
> +
> +    system.activationScripts.openafServerVar = mkIf (netInfo != "") (stringAfter [ "var" ] ''
> +      mkdir -p /var/openafs
> +      rm -f /var/openafs/NetInfo
> +      cp "${netInfo}" /var/openafs/NetInfo

It cannot. See below.
