From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nividia Drivers with Linux 5.1 are broken
Date: Thu, 09 May 2019 06:26:41 +0000
Message-ID: <61165.c490761024@nixpkgs.nixlore.dev>
In-Reply-To: <61165@nixpkgs.nixlore.dev>
References: <61165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61165#issuecomment-490761024
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, you had to explicitly override kernel version (default is 4.19 on master).  So you do i the same way in configuration.nix
```
boot.kernelPackages = pkgs.linuxPackages_5_0;
```
(there are many equivalent ways)
EDIT: but note that 5.0 is not longterm branch, so it won't be kept for long.
