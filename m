From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-nspawn: reload or restart machines on config change
Date: Tue, 07 Apr 2020 14:18:14 +0000
Message-ID: <84608.rc404845318@nixpkgs.nixlore.dev>
In-Reply-To: <84608.rc404830983@nixpkgs.nixlore.dev>
References: <84608@nixpkgs.nixlore.dev> <84608.rc404830983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84608#discussion_r404845318
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd-nspawn.nix b/nixos/modules/system/boot/systemd-nspawn.nix
> @@ -44,6 +44,23 @@ let
>  
>    instanceOptions = {
>      options = sharedOptions // {
> +      restartOnChange = mkOption {
> +        default = true;

We actively flipped the default for this, as part of the network initialization unfortunately happens inside a shellscript outside the container, and doesn't get applied if we just apply the config inside the container.
