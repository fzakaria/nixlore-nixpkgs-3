From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tor: fix systemd service
Date: Mon, 11 Jun 2018 21:40:00 +0000
Message-ID: <41852.c396396095@nixpkgs.nixlore.dev>
In-Reply-To: <41852@nixpkgs.nixlore.dev>
References: <41852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41852#issuecomment-396396095
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should instead run the systemd service as the `tor` user instead of letting Tor switch to that user itself. This also what Arch does: https://git.archlinux.org/svntogit/community.git/tree/trunk/tor.service?h=packages/tor. Do you think that's possible?
The only problem I see is that sometimes people configure bridges to listen on 443 in order to hide the fact they are running a Tor relay. We might have to give the service additional capabilities.
