From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubernetes: 1.15.4 -> 1.16.3
Date: Mon, 14 Oct 2019 16:37:21 +0000
Message-ID: <70905.c541784770@nixpkgs.nixlore.dev>
In-Reply-To: <70905@nixpkgs.nixlore.dev>
References: <70905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70905#issuecomment-541784770
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [ ... ] has to be cfg.clusterDomain instead of just domain, right?

I think `domain` is actually correct right now, though either could work. In fact, things would be easier if we weren't using the FQDN at all right now, because of how hostname lookups work in NixOS... That's something to keep in mind for the new module.

> I would generally add this hostname option to the kube-proxy, since I think this can also fail in other usage scenarios. WDYT? I added it on top of another commit that I can easily revert it.

I think this may be the best way to go right now, though I'm sad about adding yet another ad-hoc option as needs arise. We really should generalize all those command lines in time, so that module updates aren't as necessary again. Also something to keep in mind. :smile: 

@johanot care to weigh in on that addition?
