From: "pasunboneleve" <pasunboneleve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Default kernel in nixos-19.03 doesn't find luks volume
Date: Thu, 18 Jul 2019 05:52:41 +0000
Message-ID: <60305.c512674867@nixpkgs.nixlore.dev>
In-Reply-To: <60305@nixpkgs.nixlore.dev>
References: <60305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60305#issuecomment-512674867
X-GitHub-Login: pasunboneleve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good news! I successfully booted `pkgs.linuxPackages_4_9` after running
```bash
# nixos-generate-config
```
I had `/etc/nixos/hardware-configuration.nix` in an editor window and could see it that command altered it significantly. The obvious change was in 
```nix
boot.initrd.kernelModules = [ "dm-snapshot" ];
```
which wasn't there before.

Seems to me this should be described in [Chapter 4. Upgrading NixOS](https://nixos.org/nixos/manual/index.html#sec-upgrading)?
