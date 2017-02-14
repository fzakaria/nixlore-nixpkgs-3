From: "ixmatus" <ixmatus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] Adding setcap-wrapper functionality to Nix
Date: Tue, 14 Feb 2017 13:36:51 +0000
Message-ID: <16654.rc101035179@nixpkgs.nixlore.dev>
In-Reply-To: <16654.rc101008627@nixpkgs.nixlore.dev>
References: <16654@nixpkgs.nixlore.dev> <16654.rc101008627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16654#discussion_r101035179
X-GitHub-Login: ixmatus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
> @@ -347,7 +347,7 @@ sub in {
>  
>      # Skip special filesystems.
>      next if in($mountPoint, "/proc") || in($mountPoint, "/dev") || in($mountPoint, "/sys") || in($mountPoint, "/run") || $mountPoint eq "/var/lib/nfs/rpc_pipefs";
> -    next if $mountPoint eq "/var/setuid-wrappers";
> +    next if $mountPoint eq "/run/wrappers";

Yeah it isn't, this was legacy from when I simply did a find-replace. Thanks for catching this.
