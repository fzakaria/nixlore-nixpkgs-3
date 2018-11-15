From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Disable nscd caching
Date: Thu, 15 Nov 2018 10:06:47 +0000
Message-ID: <50316.c438986504@nixpkgs.nixlore.dev>
In-Reply-To: <50316@nixpkgs.nixlore.dev>
References: <50316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50316#issuecomment-438986504
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Couldn't we enable systemd-resolved (and add the `resolve` nss module in nsswitch) for that instead? It follows the caching rules from the DNS records instead of an arbitrary number in a config file. Seems like a more fool-proof approach to me.  

Caching of nscd should at least be disabled when systemd-resolved is enabled.

I would prefer to use nscd as little as possible and use caching behaviour of well-chosen nss modules instead (sssd , resolved , etc)
