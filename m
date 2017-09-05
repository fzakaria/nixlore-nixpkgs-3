From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: security.lockKernelModules hides(?) /boot device
Date: Tue, 05 Sep 2017 13:02:06 +0000
Message-ID: <29019.c327168158@nixpkgs.nixlore.dev>
In-Reply-To: <29019@nixpkgs.nixlore.dev>
References: <29019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29019#issuecomment-327168158
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably you need `fat` and `vfat` preloaded, and maybe `nls_iso8859_1` and `nls_cp437`.

I guess we could try to add all modules required by known filesystems, similar to what we already do for filesystems required in the initrd (see e.g. `nixos/modules/tasks/filesystems/vfat.nix`).
