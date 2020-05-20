From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/nsswitch cleanup nss modules
Date: Wed, 20 May 2020 12:50:09 +0000
Message-ID: <87016.c631453065@nixpkgs.nixlore.dev>
In-Reply-To: <87016@nixpkgs.nixlore.dev>
References: <87016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87016#issuecomment-631453065
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have disabled nscd because I do not want to erase the boundary between Linux network namespaces when it comes to DNS — otherwise the requests from nscd-aware applications originate from the nscd namespace rather than the application namespace. (Here are the relevant bits of my config: https://github.com/NixOS/nixpkgs/issues/52411#issuecomment-450634952.) I know that this disables some systemd-based name resolution and I'm OK with that since I never encounter such names.

I'd suggest this edit:

> NSS modules from system.nssModules (/nix/store/…) will not be loaded unless nscd is enabled. Disabling nscd breaks systemd dynamic user lookup and container hostname resolution. To enable nscd, do not set services.nscd.enable = false; to proceed without nscd, set system.nssModules = lib.mkForce [ ].
