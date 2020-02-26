From: "dayflip" <dayflip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Long startup and shutdown on 20.03 BETA
Date: Wed, 26 Feb 2020 01:07:10 +0000
Message-ID: <80871.c591180931@nixpkgs.nixlore.dev>
In-Reply-To: <80871@nixpkgs.nixlore.dev>
References: <80871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80871#issuecomment-591180931
X-GitHub-Login: dayflip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I figure out my issue with boot. It now under 30sec. 
>Startup finished in 14.828s (firmware) + 4.153s (loader) + 5.459s (kernel) + 2.913s (userspace) = 27.353s 
graphical.target reached after 2.910s in userspace

Change I made so far. 
>networking.useDHCP = false;
#networking.interfaces.enp10s0.useDHCP = true;
#networking.interfaces.wlp8s0.useDHCP = true;

And added `connman` for my network + `iwd` for wifi backend.
But there a new issue.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.5.5, NixOS, 20.03beta-410.67c24f6f8a7 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(root): `"nixos-20.03beta-410.67c24f6f8a7"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Now if I `reboot` or `poweroff`. I only get this: `_`
No other info pop up for me. Just `_`. It does not blinks.
