From: "isaacaggrey" <isaacaggrey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: minikube and its drivers
Date: Wed, 25 Jul 2018 22:57:17 +0000
Message-ID: <34448.c407922476@nixpkgs.nixlore.dev>
In-Reply-To: <34448@nixpkgs.nixlore.dev>
References: <34448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34448#issuecomment-407922476
X-GitHub-Login: isaacaggrey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same issue with my minikube installation having errors creating host-only adapters. Some combination (not necessarily in this order) of removing `~/.minikube`, `minikube delete`, and reinstalling Virtualbox (and rebooting) seems to have done the trick.

`minikube logs -f` also gives you more detailed information (I later got stuck with "Starting cluster components" that eventually fixed as well).

I did notice a few attempts before it finally worked that in the VirtualBox GUI I saw an inaccessible `minikube` instance. I also tried to use the GUI to boot the VM to see if I could just fiddle around with the VM (I just wanted to see if the boot worked but I didn't do anything while in the VM) and after that point it seems like I made more progress.

For whatever it's worth:
* the host-only adapter it ended up making is called `vboxnet2`
* I have `virtualisation.virtualbox.host.addNetworkInterface = true;` set in my `configuration.nix` file
