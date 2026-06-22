From: "SaltedFishesNG" <SaltedFishesNG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cryptsetup: make systemd token modules discoverable
Date: Mon, 22 Jun 2026 17:26:23 +0000
Message-ID: <487497.c4771023307@nixpkgs.nixlore.dev>
In-Reply-To: <487497@nixpkgs.nixlore.dev>
References: <487497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487497#issuecomment-4771023307
X-GitHub-Login: SaltedFishesNG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260622172623.My4q_5ZzojeHNdiZK9sgCdcYPUEsfyBV6Wob-3hrQpQ@z>

> That's exactly what I mean though. These are plugins. We should make this a system where the parts get compiled with a normal dependency graph and then get combined later according to the use case, because that's what plugins are for.

I agree that proper plugin support would be a cleaner long-term direction.

But... at least today, there don't seem to be many packages in nixpkgs that use cryptsetup, and the only cryptsetup plugin we currently package is the one provided by systemd.

I'm also not sure what the interface would look like in practice. If systemd remains the only plugin and is enabled by default, the resulting abstraction may end up being a bit awkward.....
