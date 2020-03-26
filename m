From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pixiecore: init
Date: Thu, 26 Mar 2020 15:51:00 +0000
Message-ID: <83406.c604509490@nixpkgs.nixlore.dev>
In-Reply-To: <83406@nixpkgs.nixlore.dev>
References: <83406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83406#issuecomment-604509490
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review @Profpatsch . Is it OK like that or should I use `<literal>` around `port` and `statusPort`?

EDIT: I also made `initrd` and `cmdLine` optional since you can boot netboot.xyz with only:
```nix
kernel = "https://boot.netboot.xyz/ipxe/netboot.xyz.lkrn";
```
https://github.com/NixOS/nixpkgs/blob/3ae89bc8a19ac92f9b7e772c2da1cd7d76f285d2/nixos/modules/services/networking/pixiecore.nix#L15-L21

> It would be also great if you could update the wiki after that.

Yep. I also have another PR in the work that might be nice.
