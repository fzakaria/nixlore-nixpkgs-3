From: "cmfwyp" <cmfwyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stage2 - replace tmp.mount with tmpfs handling on bootup/activation
Date: Thu, 04 Aug 2016 04:44:54 +0000
Message-ID: <14778.c237451392@nixpkgs.nixlore.dev>
In-Reply-To: <14778@nixpkgs.nixlore.dev>
References: <14778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14778#issuecomment-237451392
X-GitHub-Login: cmfwyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sheenobu

> Still on the fence as fileSystem changes are applied during switch-to-configuration (correct me if I'm wrong, please) where /tmp is a place we don't want that to happen.

Applying the configuration directly is what `nixos-rebuild switch` is supposed to do, though. The `nixos-rebuild boot` command can be used to set it up now but only activate the configuration on next boot. I think that if configuration changes can break the system, the system administrator should simply not use `nixos-rebuild switch` and should instead set the configuration to be activated on next boot. One rationale for this is that there are already plenty of ways to break things on a running system with `nixos-rebuild switch`.

Removing tmp.mount from basic.target isn't an elegant solution, but it's still more elegant than duplicating the options specifically for tmp, and without removing tmp.mount from basic.target I would still prefer the fileSystems approach, which will work just fine as long as `nixos-rebuild boot` is used instead of `nixos-rebuild switch`.
