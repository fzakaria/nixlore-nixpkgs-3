From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: make ctrl-alt-del target configurable.
Date: Mon, 25 Jan 2016 17:54:54 +0000
Message-ID: <12612.c174602542@nixpkgs.nixlore.dev>
In-Reply-To: <12612@nixpkgs.nixlore.dev>
References: <12612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12612#issuecomment-174602542
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to figure this out during today and had multiple approaches with this one satisfying my needs. I might have missed an obvious option, though.

Here's what I found:

systemd upstream seems to prefer setting the "ctrl-alt-del" target as a symlink to whatever you do. To make this configurable in any reasonable fashion I noticed we have to remove the symlink from the upstream list - otherwise you can only provide partial overrides. Did I miss something there?

I agree that it would be nice to set this in the generic fashion, but I didn't find a way to do an aliasing to existing targets with the current structure. Maybe more effort would be the right thing here to enable doing that.
