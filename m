From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add 'host' input parameter to nixos modules and nixpkgs
Date: Fri, 27 Feb 2015 13:17:06 +0000
Message-ID: <6497.c76392638@nixpkgs.nixlore.dev>
In-Reply-To: <6497@nixpkgs.nixlore.dev>
References: <6497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6497#issuecomment-76392638
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This definitely should be an option. The problem with extra arguments is that you can't define (i.e. set) them inside a module. If it's an option, then the module `qemu-vm.nix` can define `virtualisation.type` as `qemu`, `virtualbox-guest.nix` would define it as  `vbox`, etc.

BTW, I don't see why _Nixpkgs_ would need a `host` argument.
