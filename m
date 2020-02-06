From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fwupd: split daemon again
Date: Thu, 06 Feb 2020 19:10:49 +0000
Message-ID: <79371.rc376027422@nixpkgs.nixlore.dev>
In-Reply-To: <79371.patch.e5f7dacc93ef@nixpkgs.nixlore.dev>
References: <79371@nixpkgs.nixlore.dev> <79371.patch.e5f7dacc93ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79371#discussion_r376027422
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/fwupd.nix b/nixos/modules/services/hardware/fwupd.nix
> @@ -53,7 +53,7 @@ in {
>  
>        blacklistPlugins = mkOption {
>          type = types.listOf types.str;
> -        default = [ "test" ];

I'm seeing these are always in the config https://github.com/fwupd/fwupd/blob/4adec1b7520726bdef486070ae7b44d404f07503/data/daemon.conf#L9.
Should we mention if someone wants to specify to blacklist certain plugins it will likely be `test` and `invaiid` also?
