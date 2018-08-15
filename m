From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: add option to run qemu as non-root
Date: Wed, 15 Aug 2018 08:56:17 +0000
Message-ID: <37281.c413136364@nixpkgs.nixlore.dev>
In-Reply-To: <37281@nixpkgs.nixlore.dev>
References: <37281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37281#issuecomment-413136364
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> apparently libvirtd only picks the first user

Yes, that seems to be the case. A (somewhat non-intuitive) workaround for your config is to set `qemuRunAsRoot = true;`. This removes the first set of `user/group="qemu-libvirtd"`, leaving only your `user` and `group` from `qemuVerbatimConfig` .
