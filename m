From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/nsswitch cleanup nss modules
Date: Wed, 20 May 2020 09:20:22 +0000
Message-ID: <87016.c631353513@nixpkgs.nixlore.dev>
In-Reply-To: <87016@nixpkgs.nixlore.dev>
References: <87016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87016#issuecomment-631353513
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current error message is not very helpful, I still had to look at the source code, look up the commit and this PR to understand what is going on:

> Loading NSS modules from system.nssModules (/nix/store/…), requires services.nscd.enable being set to true.

I'd suggest a more actionable error message:

> NSS modules from system.nssModules (/nix/store/…) will not be loaded without nscd, please set system.nssModules = lib.mkForce [ ]; or services.nscd.enable = true;

(I guess that those who have already disabled nscd would rather keep it disabled and do not need this assertion at all. However, the new users might like to be warned when they disable nscd for the first time…)
