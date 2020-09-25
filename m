From: "matthias-t" <matthias-t@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DHCP in initrd
Date: Fri, 25 Sep 2020 11:37:01 +0000
Message-ID: <63941.c698880559@nixpkgs.nixlore.dev>
In-Reply-To: <63941@nixpkgs.nixlore.dev>
References: <63941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63941#issuecomment-698880559
X-GitHub-Login: matthias-t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If all you want from networkmanager is turning interfaces on or off, you can do this with `ip link set <interface> <up|down>`. You can also do ad-hoc connections to wifi using `wpa_cli`. I guess initrd networking is mostly used on servers, so demand for networkmanager interoperability might be scarce. As a last resort I guess you could take a look at

https://github.com/NixOS/nixpkgs/blob/236eb73d1bd3bd734995c51acd2ec0611f5af64f/nixos/modules/system/boot/initrd-network.nix#L123-L135

and implement this yourself using `boot.initrd.preLVMCommands` and `postMountCommands`.
