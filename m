From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "virtualbox: Enable hardening by default" breaks VirtualBox
Date: Thu, 11 Dec 2014 20:45:34 +0000
Message-ID: <5283.c66685629@nixpkgs.nixlore.dev>
In-Reply-To: <5283@nixpkgs.nixlore.dev>
References: <5283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5283#issuecomment-66685629
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, you might want to add `config.boot.kernelPackages.virtualbox.override { enableHardening = false; }` to `extraModulePackages` and `systemPackages` instead.

But since we now have a NixOS module for VirtualBox it might be a good idea to allow disabling the set up of the vboxnet interface.
