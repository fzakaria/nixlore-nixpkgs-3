From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Disable networking.firewall by default
Date: Wed, 24 Feb 2016 14:17:41 +0000
Message-ID: <12957.c188273053@nixpkgs.nixlore.dev>
In-Reply-To: <12957@nixpkgs.nixlore.dev>
References: <12957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12957#issuecomment-188273053
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see a consensus for changing this _again_ with no new arguments (we really don't want to turn the firewall on and off every few releases), and the firewall can be turned off easily for people who don't want it. Since this discussion is likely to go around in circles for a long time I'm going to close this issue. However, we could add a `networking.firewall.enable` line to the `nixos-generate-config` template to make it easier to disable.

Aside: this is not an appropriate use of `system.stateVersion`, which is only intended to preserve legacy behaviour for stateful data on disk (such as SSH host keys or PostgreSQL databases), not to make a NixOS release behave like an older version with respect to general option defaults. Because then you could have situations where destroying and recreating an EC2 instance originally upgraded from 15.09 to 16.03 would suddenly no longer have a firewall. Maybe we need to have a `system.configVersion` attribute for the purpose of setting some option defaults to legacy values.
