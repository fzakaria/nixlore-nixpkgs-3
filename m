From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] new package: nfd
Date: Thu, 29 Jan 2015 12:28:58 +0000
Message-ID: <4954.c72016425@nixpkgs.nixlore.dev>
In-Reply-To: <4954@nixpkgs.nixlore.dev>
References: <4954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4954#issuecomment-72016425
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On nixpkgs level we do this by installing examples to `$out/etc/`, but reading config from `/etc/`.

Then on nixos one can then e.g. define `environment.etc."ndn/ndn.conf"` to get something on that path (either directly or a more comfortable nixos service might exist that creates the config and activates the service, like we have `services.sshd.enable = true;`).

On non-nixos one needs to manage `/etc/` contents by hand.
