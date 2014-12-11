From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "virtualbox: Enable hardening by default" breaks VirtualBox
Date: Thu, 11 Dec 2014 17:51:52 +0000
Message-ID: <5283.c66659217@nixpkgs.nixlore.dev>
In-Reply-To: <5283@nixpkgs.nixlore.dev>
References: <5283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5283#issuecomment-66659217
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Forgot to say that I don't use the virtualbox nixos service. I just:
- Add config.boot.kernelPackages.virtualbox to boot.extraModulePackages and environment.systemPackages.
- Add the vbox kernel module names to boot.kernelModules.
- The udev rules.

I know this is not a supported configuration. But I don't want to use the virtualbox-host nixos service because it uncodnitionally sets up a network interface.

I see that this module does add a setuid wrapper around VirtualBox which I do not have. I'm wondering, why did it work before (4.3.18 I think)?
