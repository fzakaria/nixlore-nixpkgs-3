From: "cprussin" <cprussin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhcpcd service: order before network target
Date: Thu, 29 Nov 2018 00:13:26 +0000
Message-ID: <44524.c442655787@nixpkgs.nixlore.dev>
In-Reply-To: <44524@nixpkgs.nixlore.dev>
References: <44524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44524#issuecomment-442655787
X-GitHub-Login: cprussin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW arch linux _does_ order `dhcpcd.service` before `network.target`, but it also uses the `-b` flag for dhcpcd, which causes it to fork to the background immediately and not wait for a lease (nix uses `-w`, which forks the process after the lease is acquired).  So actually while Arch has that unit ordering, it does _not_ enforce that the network is up before reaching `network.target` (or for that matter, I would expect, `network-online.target`).

I don't think `-b` is the right fix--using it means we essentially can't reliably ensure `network-online.target` actually means the network is online.  I think that ordering `dhcpcd.service` before `network-online.target` and after `network.target` would be the correct solution.
