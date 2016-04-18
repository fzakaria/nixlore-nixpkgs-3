From: "sheenobu" <sheenobu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stage2 - replace tmp.mount with tmpfs handling on bootup/activation
Date: Mon, 18 Apr 2016 17:27:01 +0000
Message-ID: <14778.c211486443@nixpkgs.nixlore.dev>
In-Reply-To: <14778@nixpkgs.nixlore.dev>
References: <14778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14778#issuecomment-211486443
X-GitHub-Login: sheenobu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I agree with @lethalman that it would be nicer to handle this via fileSystems

Still on the fence as fileSystem changes are applied during switch-to-configuration (correct me if I'm wrong, please) where /tmp is a place we don't want that to happen.

> Preventing /tmp from being mounted in a running system could probably be accomplished by dropping the dependency on tmp.mount in basic.target (I think that should be enough to stop switch-to-configuration starting it).

Good point, though i'm wary about messing with basic.target (since it's core systemd and not a nixos provided unit). basic.target has a whole special case for tmp.mount
