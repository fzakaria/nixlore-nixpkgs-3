From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] connman: 1.37 -> 1.38
Date: Tue, 03 Mar 2020 15:00:55 +0000
Message-ID: <80812.c593994885@nixpkgs.nixlore.dev>
In-Reply-To: <80812@nixpkgs.nixlore.dev>
References: <80812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80812#issuecomment-593994885
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, we'll have to wait for a judgement from a more seasoned contributor.

Agreed. Allow me to summon @worldofpeace to judge on this issue as they supported this approach in https://github.com/NixOS/nixpkgs/pull/79864#issuecomment-591089959 

> Can you add my other fixes that are unrelated to the options?

Sure. As for the removal of `lowPrio`, you got it. But as for:

> - moved runtime deps to `buildInputs`

I see that in https://github.com/erikarvstedt/nixpkgs/blob/1860c678353d1a9d9706bff7581abcb4a5cc0944/pkgs/tools/networking/connman/connman.nix#L47 . My opinion is that this is an imposition we shouldn't take. Just because a connman derivation was built with (e.g) a certain vpn feature enabled, it doesn't mean that  all of the (e.g) openvpn derivation should be downloaded to a user's `/nix/store`. If a user would like to couple connman with say openvpn, he should handle that in `/etc/nixos/configuration.nix` somehow and not most people wouldn't do that.
