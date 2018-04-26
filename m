From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] #39225 - added fix for zfs dracut support
Date: Thu, 26 Apr 2018 22:07:00 +0000
Message-ID: <39574.rc184544883@nixpkgs.nixlore.dev>
In-Reply-To: <39574.patch.e0655f93c004@nixpkgs.nixlore.dev>
References: <39574@nixpkgs.nixlore.dev> <39574.patch.e0655f93c004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39574#discussion_r184544883
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
> @@ -130,6 +130,11 @@ let
>  
>          # Remove tests because they add a runtime dependency on gcc
>          rm -rf $out/share/zfs/zfs-tests
> +
> +        # Add modprobe zfs if missing ()
> +        if ! grep --quiet 'modprobe zfs' $(out)/lib/dracut/90zfs/mount-zfs.sh; then
> +          sed -i '/udevadm settle/s/^/modprobe zfs 2>\/dev\/null&\n/' $(out)/lib/dracut/90zfs/mount-zfs.sh

How does this fix NixOS? We are not using dracut.
