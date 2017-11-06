From: "kuznero" <kuznero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rabbit MQ management UI is not accessing when running with nixos 17.09 + docker 17.09
Date: Mon, 06 Nov 2017 22:41:48 +0000
Message-ID: <30289.c342312641@nixpkgs.nixlore.dev>
In-Reply-To: <30289@nixpkgs.nixlore.dev>
References: <30289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30289#issuecomment-342312641
X-GitHub-Login: kuznero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran manual tests with building up nix configuration in VirtualBox starting from almost blank one and to the configuration I typically use for development purposes. And I managed to figure out finally that this issue appears only when `networking.networkmanager.enable = true;`, otherwise, it works as it should! Default value for it is `false` that is why many simply don't notice it.

Here is a little description for the `networking.networkmanager.enable` option:

> Whether to use NetworkManager to obtain an IP address and other configuration for all network interfaces that are not manually configured. If enabled, a group networkmanager will be created. Add all users that should have permission to change network settings to this group.

So, solution `#1` is to simply disable network manager.

And, solution `#2` could be to make sure that user that runs `rabbitmq:3.6.12-management` is part of `networkmanager` group. But that would be strictly speaking a bit strange since e.g. user that runs `rabbitmq:3.6.12-management` has `uid=999` and it would be strange to make it part of `networkmanager` group. More strange it would be to have other such services configure in the same way. 

So, for now I am simply disabling `networkmanager`.

@NeQuissimus, please let me know if you still want this issue to be opened. Otherwise, I think I will close it.
