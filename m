From: "Djabx" <Djabx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "Safe" auto-upgrades
Date: Thu, 28 Jul 2022 11:54:18 +0000
Message-ID: <34902.c1198040662@nixpkgs.nixlore.dev>
In-Reply-To: <34902@nixpkgs.nixlore.dev>
References: <34902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34902#issuecomment-1198040662
X-GitHub-Login: Djabx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I'm using nixos on my laptop witch I turn off when I have finished my work.

My problem with the actual `autoUpgrade` feature is:
* if I enable `reboot` option, my computer may reboot when not intended,
* if `autoUpgrade` (but no reboot) is enable (let say at 1PM), I may loose my chrome/firefox (whatever) session because the update change the "current" version.

I suppose, a simple solution for my use case would be `autoUpgrade` with `nixos-rebuild boot --upgrade` instead of `nixos-rebuild switch --upgrade`.
