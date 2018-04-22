From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/boot: rename network interfaces already in stage 1
Date: Sun, 22 Apr 2018 13:28:54 +0000
Message-ID: <39329.c383381722@nixpkgs.nixlore.dev>
In-Reply-To: <39329@nixpkgs.nixlore.dev>
References: <39329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39329#issuecomment-383381722
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, this might break initrd networking if you have custom stage 1 code containing hard coded references to `eth0` etc. 

It could break it even without anything custom because nix has no way of knowing which interfaces exist on a booted system, hence it can't check/warn about anything. Including "ip" kernel parameter `initrd.network` asks you to use.

> breaking master

Well, I'm ok with breaking master if no trivial change can fix it, but `configVersion` is a fairly trivial patchset and using it here would fix everything.
