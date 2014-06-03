From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker support
Date: Tue, 03 Jun 2014 09:36:29 +0000
Message-ID: <1088.c44943301@nixpkgs.nixlore.dev>
In-Reply-To: <1088@nixpkgs.nixlore.dev>
References: <1088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1088#issuecomment-44943301
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CMCDragonkai Docker is used primarily for process virtualization. So you have a bunch of processes and you start them with something like supervisord, or init scripts. Well you can theoretically run nixos inside docker(because it's using lxc) in privileged mode, it was never designed for such tasks. If you want to distribute your development environment i would advice you to use something like vagrant, it even has a plugin for lxc and also nixos plugin or https://github.com/kiberpipa/nix-rehash. For deployment use nixops, or something like https://github.com/kiberpipa/nix-rehash/blob/master/container.nix that would give you auto updatable, installable linux containers(something like heroku). I would also like someone to explain me docker philosophy, because it seems to me it's hacking stuff that was already hacked(init scripts). On the other hand nixos is somehow too constrained for me, because everything is deterministic, what i would really need is just some scriptable distributed process manager that would use nixpkgs for package base. Well i might write it, thanks for implanting me that idea(you know movie inception :P)
