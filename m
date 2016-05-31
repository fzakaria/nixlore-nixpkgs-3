From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NAT module: allow hot rules replace after `nixos-rebuild switch`
Date: Tue, 31 May 2016 12:27:05 +0000
Message-ID: <15815.c222673410@nixpkgs.nixlore.dev>
In-Reply-To: <15815@nixpkgs.nixlore.dev>
References: <15815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15815#issuecomment-222673410
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra I have more information on this subject, wrt firewall.

When I change option `networking.firewall.allowedTCPPorts`, firewall service does reload, so here I confirm you that reload works.

When I disable firewall with `networking.firewall.enable = lib.mkForce false;`, it is stopped.

But when I enable firewall again with `networking.firewall.enable = lib.mkForce true;`, it doesn't start. Actually, this is the same as with NAT - no changes are applied because nat service didn't start with `networking.nat.enable = true;`.

After I manually `sudo start firewall` reloading on config changes works again.

All tests I'm doing in container.
