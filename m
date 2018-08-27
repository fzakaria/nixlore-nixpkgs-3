From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/boot: rename network interfaces already in stage 1
Date: Mon, 27 Aug 2018 08:04:31 +0000
Message-ID: <39329.c416148414@nixpkgs.nixlore.dev>
In-Reply-To: <39329@nixpkgs.nixlore.dev>
References: <39329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39329#issuecomment-416148414
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm speculating, but this may be caused by older versions of NixOS/nix/qemu on different builders. 

I will try to make the `predictable-interface-names` test more robust by grepping for a pattern instead of a hardcoded interface name. That should work around this issue and fix it on aarch64.

The `initrd-networking-ssh.predictable` test cannot be fixed this way because the expression must hardcode the interface name to start initrd networking. It will always fail on builders where that name is different. But that's a separate issue regarding uniform setup of our CI infrastructure and/or reproducible results of our qemu-based test framework - out of scope of this PR.
