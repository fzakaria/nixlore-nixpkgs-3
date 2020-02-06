From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fwupd: split daemon again
Date: Thu, 06 Feb 2020 19:15:24 +0000
Message-ID: <79371.rc376029769@nixpkgs.nixlore.dev>
In-Reply-To: <79371.rc376027422@nixpkgs.nixlore.dev>
References: <79371@nixpkgs.nixlore.dev> <79371.rc376027422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79371#discussion_r376029769
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/fwupd.nix b/nixos/modules/services/hardware/fwupd.nix
> @@ -53,7 +53,7 @@ in {
>  
>        blacklistPlugins = mkOption {
>          type = types.listOf types.str;
> -        default = [ "test" ];

Maybe we could move this to `config` and require mkForce if someone wants to override it.
