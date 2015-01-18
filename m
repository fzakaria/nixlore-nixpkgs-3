From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Enable /etc/rc.local compatibility via systemd
Date: Sun, 18 Jan 2015 11:36:50 +0000
Message-ID: <5819.c70404788@nixpkgs.nixlore.dev>
In-Reply-To: <5819@nixpkgs.nixlore.dev>
References: <5819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5819#issuecomment-70404788
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think if you don't want or don't know how to write nix modules and already run a server then you are running the wrong distro. There's no reason why you should run nixos instead of another distro if you write scripts like that.
By writing rc.local like that you already lost every nixos benefit.
1. The scheduler choice should go into an activationScript in my opinion, not rc.local.
2. The opendkim must be a systemd service.

No matter what, drop that rc.local and write proper nix code.
