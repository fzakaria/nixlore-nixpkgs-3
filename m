From: "ReliefCrew" <ReliefCrew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AppArmor fails to load with kernel 5.1.0
Date: Wed, 19 Aug 2020 23:24:01 +0000
Message-ID: <61145.c676807128@nixpkgs.nixlore.dev>
In-Reply-To: <61145@nixpkgs.nixlore.dev>
References: <61145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61145#issuecomment-676807128
X-GitHub-Login: ReliefCrew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmmm, this seems to be fixed by a reboot. Is there some way to say "reboot required" from `nixos-rebuild switch`?

Just reproduced this by adding `virtualisation.lxd.enable = true;` to `/etc/nixos/configuration.nix`.

Making a reboot unnecessary would be even better :-) Either way the problem still exists and significantly impacts usability... any plans on addressing it?
