From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3 B+ doesn't boot on kernel 5.4.23
Date: Thu, 27 May 2021 09:54:44 +0000
Message-ID: <82455.c849500431@nixpkgs.nixlore.dev>
In-Reply-To: <82455@nixpkgs.nixlore.dev>
References: <82455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82455#issuecomment-849500431
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you are hitting this issue https://github.com/NixOS/nixpkgs/issues/97064: the kernels seems to be too big for uboot with default configuration. Several workarounds are presented, the simplest is maybe to pin an older kernel, for instance via:

```
boot.kernelPackages = pkgs.linuxPackages_rpi3;
```

A patch is also given, and a PR https://github.com/NixOS/nixpkgs/pull/108975  has been merged to support bigger kernels, but it only applies to new installs I think. To apply it to new install, again, several methods are proposed, like:

> For reference: If you are experiencing this issue on an existing installation, try to replace the files in your firmware partition with those from a recent sdImage.
