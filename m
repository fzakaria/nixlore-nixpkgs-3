From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firewall: fix rpfilter blocking dhcp offers when no ip was bound yet
Date: Sun, 19 Nov 2017 23:45:54 +0000
Message-ID: <31839.c345560534@nixpkgs.nixlore.dev>
In-Reply-To: <31839@nixpkgs.nixlore.dev>
References: <31839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31839#issuecomment-345560534
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are right, the first DHCP `OFFER` message is being dropped.
On my machine with `networking.firewall.checkReversePath = false;` the same issues occurs and wouldn't be fixed by your proposed solution.

My recommendation would be to actually allow incoming sport 67 & dport 68 udp packets. Possibly only when there is some kind of DHCP client / NetworkManager / … is configured.
