From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-ami: update nvme_core.io_timeout for linux kernel >= 4.15
Date: Sun, 22 Mar 2020 04:37:14 +0000
Message-ID: <82696.rc396053668@nixpkgs.nixlore.dev>
In-Reply-To: <82696.rc396044942@nixpkgs.nixlore.dev>
References: <82696@nixpkgs.nixlore.dev> <82696.rc396044942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82696#discussion_r396053668
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/maintainers/scripts/ec2/amazon-image.nix b/nixos/maintainers/scripts/ec2/amazon-image.nix
> @@ -10,8 +10,7 @@ in {
>  
>    # Required to provide good EBS experience,
>    # https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/nvme-ebs-volumes.html#timeout-nvme-ebs-volumes
> -  # TODO change value to 4294967295 when kernel is updated to 4.15 or later
> -  config.boot.kernelParams = [ "nvme_core.io_timeout=255" ];
> +  config.boot.kernelParams = [ "nvme_core.io_timeout=4294967295" ];

Updated accordingly, appears to be working on my 20.03 build:

```
$ nix show-derivation /nix/store/dnm13wvmrxp7w1jmf43jr2sls7z9idg5-nixos-system-unnamed-20.09pre130979.gfedcba.drv | grep 'kernelParams"'
      "kernelParams": "panic=1 boot.panic_on_fail console=ttyS0 nvme_core.io_timeout=4294967295 loglevel=4",
```
