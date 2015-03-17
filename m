From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove unnecessary uses of static ids
Date: Tue, 17 Mar 2015 07:02:30 +0000
Message-ID: <6843.c82163574@nixpkgs.nixlore.dev>
In-Reply-To: <6843@nixpkgs.nixlore.dev>
References: <6843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6843#issuecomment-82163574
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wizeman you're right. Removing static ids is a bit risky and has no immediate benefit that I can think of. The policy set out in ids.nix states that you shouldn't use numbers above 399, but there's still quite a bit to go.

Some services are by their nature unlikely to ever produce data anyone would care about moving between systems, though: nscd, rtkit, polkituser, dnsmasq, dhcpcd (this id isn't even used, as far as I can tell) are some obvious candidates.

I personally don't care too much about removing static ids, so if there's a consensus that this brings more risk than benefit or a is complete waste of time, then by all means close this issue.
