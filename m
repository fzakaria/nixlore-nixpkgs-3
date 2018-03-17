From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] WIP: nixos/kubernetes: Fix tests on Hydra and OfBorg
Date: Sat, 17 Mar 2018 00:06:18 +0000
Message-ID: <37199.c373876404@nixpkgs.nixlore.dev>
In-Reply-To: <37199@nixpkgs.nixlore.dev>
References: <37199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37199#issuecomment-373876404
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I've now incorporated the changes as suggested by the discussions in #36739 (plus the few commits that would permit the whole thing to succeed if certs.nix is fixed.)

The problem at hand now is that every certificate/key file that kube components are now pointing at are actually files containing the *paths* to the cert/key instead of the actual cert/key data.

I do not think I'll manage to resolve this.
