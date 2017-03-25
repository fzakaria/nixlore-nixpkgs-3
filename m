From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdm crash on unstable
Date: Sat, 25 Mar 2017 20:39:50 +0000
Message-ID: <24172.c289238112@nixpkgs.nixlore.dev>
In-Reply-To: <24172@nixpkgs.nixlore.dev>
References: <24172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24172#issuecomment-289238112
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After running the test, I can confirm that it tries to run gdm under X instead of wayland. I can not find @globins error message "window manager gnome3 not found" in my logs.

Also I can NOT reproduce the problems with my working nixos config in a vm. I reverted @globin s revert commit from above and was able to start a vm with my config. Inside the VM, gdm was started under wayland and I could login to a working gnome environment.

May the failing gnome-gdm test be a false positive?

Sidenote: I had to change in nixos/modules/virtualisation/qemu-vm.nix
services.timesyncd.enable = false;
to
services.timesyncd.enable = mkVMOverride false;
