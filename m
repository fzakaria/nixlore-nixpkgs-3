From: "archseer" <archseer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Migrate to cgroupsv2
Date: Sun, 06 Dec 2020 07:19:31 +0000
Message-ID: <73800.c739466312@nixpkgs.nixlore.dev>
In-Reply-To: <73800@nixpkgs.nixlore.dev>
References: <73800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73800#issuecomment-739466312
X-GitHub-Login: archseer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm so apparently this is solvable: https://wiki.archlinux.org/index.php/security#hidepid

> For user sessions to work correctly, an exception needs to be added for systemd-logind:
>
> `/etc/systemd/system/systemd-logind.service.d/hidepid.conf`
> ```
> [Service]
> SupplementaryGroups=proc
> ```

The patches mentioned in the systemd issue also [landed in 5.8](https://lore.kernel.org/lkml/875zc8kxyg.fsf@x220.int.ebiederm.org/) so it might get resolved in upstream systemd

Edit: The supplementary group is apparently already applied under `nixos/modules/security/hidepid.nix`, hmm. I guess it doesn't fix the issue
