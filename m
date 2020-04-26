From: "joriatyBen" <joriatyBen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grub efi fails on latest nixos-unstable
Date: Sun, 26 Apr 2020 19:02:06 +0000
Message-ID: <61718.c619606316@nixpkgs.nixlore.dev>
In-Reply-To: <61718@nixpkgs.nixlore.dev>
References: <61718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61718#issuecomment-619606316
X-GitHub-Login: joriatyBen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lheckemann thank you for the hints. Either `canTouchEfiVariables` nor `efiInstallAsRemovable` had been set. I tried to `nixos-install` and mount the filesystems, but no filesystems were found. This brought me to the conclusion that something was totally messed up there. I fresh installed nixos und used the  `-I nixpkgs=channel:nixos-20.03` option - worked! 
@asymmetric thank you, i switched to systemd-boot for now!
