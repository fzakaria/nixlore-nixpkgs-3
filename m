From: "ejpcmac" <ejpcmac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `boot.initrd.network.ssh.hostRSAKey` breaks activation if removed
Date: Tue, 14 Jul 2020 02:40:06 +0000
Message-ID: <34262.c657932173@nixpkgs.nixlore.dev>
In-Reply-To: <34262@nixpkgs.nixlore.dev>
References: <34262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34262#issuecomment-657932173
X-GitHub-Login: ejpcmac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Self reply: I’ve re-organised yesterday the files in my config repository, moving my dropbear host RSA key—and correctly updating the relevant configuration line, forgetting about this issue. I’ve lost something like 40 minutes trying to remember how to fix it. For others—and maybe future self—who encounter this issue, follows a procedure that works to move the key file:

1. Keep the file at the same place, otherwise the initrd builder is unhappy.
2. Comment out the `boot.initrd.network.ssh` section.
3. `sudo nixos-rebuild switch`
4. `sudo nix-collect-garbage -d` (yes, all your generations are gone…)
5. `sudo nixos-rebuild switch` => this updates the `/boot` partition, effectively updating boot entries and the initrd.
6. Move the key file (doing a new `sudo nixos-rebuild switch` without changing the config should then work, as the initrd refering to it is now gone.
7. Uncomment the `boot.initrd.network.ssh` section and update `hostRSAKey`.
8. `sudo nixos-rebuild switch`
9. You should be fine.
