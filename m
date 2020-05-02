From: "vojta001" <vojta001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ipfs: 0.4.23 -> 0.5.0
Date: Sat, 02 May 2020 11:50:07 +0000
Message-ID: <86242.rc418949141@nixpkgs.nixlore.dev>
In-Reply-To: <86242.patch.496899068e92@nixpkgs.nixlore.dev>
References: <86242@nixpkgs.nixlore.dev> <86242.patch.496899068e92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86242#discussion_r418949141
X-GitHub-Login: vojta001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/ipfs.nix b/nixos/modules/services/network-filesystems/ipfs.nix
> @@ -38,7 +38,6 @@ let
>      wants = [ "ipfs-init.service" ];
>      # NB: migration must be performed prior to pre-start, else we get the failure message!
>      preStart = ''
> -      ipfs repo fsck # workaround for BUG #4212 (https://github.com/ipfs/go-ipfs/issues/4214)
>      '' + optionalString cfg.autoMount ''

Shouldn't the empty string be removed as well?
