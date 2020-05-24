From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] acme-dns: init at 0.8
Date: Sun, 24 May 2020 22:49:42 +0000
Message-ID: <83474.c633312126@nixpkgs.nixlore.dev>
In-Reply-To: <83474@nixpkgs.nixlore.dev>
References: <83474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83474#issuecomment-633312126
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, this should at long last be ready for review again. I switched away from `DynamicUser`, integrated `systemd-confinement`, and did more thorough testing of the sandboxing options. Ironically, the `systemd-analyze security` exposure level went up slightly due to no longer being able to set `ProtectSystem`, but the practical service isolation has gone up.

I also added some documentation to the ACME section of the manual; I replaced the BIND section with it as suggested in #86347, since I think it'll probably be more appropriate for most users than running a full authoritative DNS server for their domains, and the manual is already quite long. I'd appreciate feedback on this, since it was written quite quickly and there's a fair amount of arcane detail to cover in a small amount of space. In particular, I'm not confident the advice for DNS providers that don't fully support glue records (as e.g. Cloudflare doesn't) is clear enough.

> @emilazy do you mean, this should wait until #87661 has been merged?

Not sure that PR will land as-is, at least not imminently, and if it does this won't be the only module that could be refactored to use it, so it should be fine to merge as-is.

@ofborg test acme acme-dns
