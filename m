From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fixed hostId on installation media
Date: Tue, 17 Nov 2015 17:46:15 +0000
Message-ID: <11085.c157450146@nixpkgs.nixlore.dev>
In-Reply-To: <11085@nixpkgs.nixlore.dev>
References: <11085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11085#issuecomment-157450146
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It could be randomly generated, but then if you reboot and boot again from the LiveCD without having exported your ZFS pool, ZFS would complain that the pool might be in user from another system.

ZFS uses the `hostId` to prevent a ZFS pool from being imported at the same time on 2 different machines, which can lead to catastrophic loss of data. Personally, I think this is unlikely this would happen when booting from a LiveCD. I find the above scenario of ZFS thinking that your machine has changed simply because you rebooted, is more likely to happen and it can lead to user confusion, but I'd be happy to reconsider if anyone feels strongly about this issue.

Can you post the output of the failed `nixos-rebuild switch` after having set `networking.hostId`?
