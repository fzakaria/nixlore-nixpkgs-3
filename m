From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Concerning warning log related to networking.interfaces.<name?>.tempAddress
Date: Mon, 15 Jun 2020 11:02:36 +0000
Message-ID: <86764.c644060104@nixpkgs.nixlore.dev>
In-Reply-To: <86764@nixpkgs.nixlore.dev>
References: <86764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86764#issuecomment-644060104
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`man udev` indicates (emphasis is mine):
> The kernel usually just assigns **unpredictable** device names based on the order of discovery.

as well as:
>       $kernel, %k
>           The kernel name for this device.

So it seems the kernel does not respect [Predictable Network Interface Names](https://www.freedesktop.org/wiki/Software/systemd/PredictableNetworkInterfaceNames/) .

@lheckemann @volth: you worked on the following code, do you know what is happening?
https://github.com/NixOS/nixpkgs/blob/a448d9156b54cb5970725c5b9bc17f93667b4cac/nixos/modules/tasks/network-interfaces.nix#L1169
