From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing ZFS on the initial boot
Date: Tue, 01 Jul 2014 06:49:55 +0000
Message-ID: <3125.c47622513@nixpkgs.nixlore.dev>
In-Reply-To: <3125@nixpkgs.nixlore.dev>
References: <3125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3125#issuecomment-47622513
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Shados what do you suggest as the solution then?

There seems to be a few confusing ways to bring ZFS in:

```
boot.initrd.supportedFilesystems = ["zfs"];
boot.supportedFilesystems = ["zfs";
boot.initrd.availableKernelModules = ["zfs"];
boot.initrd.kernelModules = ["zfs"];
boot.kernelModules = ["zfs"];
nix-env -i zfs
```

I've tried them all. Only the supportedFilesystems actually install ZFS to be able to use in the current session. The kernelModules seems to do some work, but zfs is not available on the current session. Now trying to install zfs using `nix-env -i zfs`.
