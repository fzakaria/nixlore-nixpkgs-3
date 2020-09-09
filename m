From: "adamlwgriffiths" <adamlwgriffiths@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirtd: impossible to add hooks
Date: Wed, 09 Sep 2020 06:27:53 +0000
Message-ID: <51152.c689336139@nixpkgs.nixlore.dev>
In-Reply-To: <51152@nixpkgs.nixlore.dev>
References: <51152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51152#issuecomment-689336139
X-GitHub-Login: adamlwgriffiths
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is, you can't do that simply with configuration.nix, I believe it requires a custom builder or just manually dumping the files there.
I could be very wrong, but I can't see anything in Nix that let's me easily make a file in configuration.nix.

I'm also having limited success in getting the hooks to work manually, it seems you need to restart libvirt/qemu for the hooks to be detected, so just writing the files manually doesn't seem to do anything without restarting the service / system.

Having the hooks exposed for a VM definition or libvirt globally would be helpful here.
