From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing NixOS in a container with a non-NixOS host is painful
Date: Thu, 19 Oct 2017 00:32:20 +0000
Message-ID: <9884.c337765700@nixpkgs.nixlore.dev>
In-Reply-To: <9884@nixpkgs.nixlore.dev>
References: <9884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9884#issuecomment-337765700
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of this writing, this has gotten pretty simple (although it's still a few steps away from plug-and-play). Many thanks to those who came before me; here's what I learned from them and a little trial-and-error:

Pick your build from [this list](https://hydra.nixos.org/search?query=nixos.containerTarball.x86_64-linux). Choose the last successful job, copy the URL of its build product, and use it below.

```sh
url=https://hydra.nixos.org/build/62686007/download/1/nixos-system-x86_64-linux.tar.xz
name=my-nixos
path=/var/lib/machines/$name
sudo machinectl pull-tar --verify=no $url $name
sudo mkdir $path/etc
sudo touch $path/etc/os-release
sudo mkdir $path/sbin
sudo ln -s /init $path/sbin/init
```

As with every nspawn container, you can configure it by creating an `/etc/systemd/nspawn/$name.nspawn` (see [man page](https://www.freedesktop.org/software/systemd/man/systemd.nspawn.html)). Here's mine—this is the simplest way to get internet access from inside the container:
```
[Exec]
PrivateUsers=no

[Files]
Bind=/home

[Network]
Private=no
VirtualEthernet=no
```

Now you're ready to run:
```sh
sudo machinectl start $name
sudo machinectl shell $name
sudo machinectl stop $name
```

Before you run your first `nixos-rebuild`, if your host is running an sshd, you may want to add `services.openssh.enable = false;` to your `configuration.nix` to prevent a port conflict.

Tested on Arch Linux, but I don't see why it wouldn't work on other systemd distros.
