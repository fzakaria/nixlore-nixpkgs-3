From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: Improve import handling
Date: Mon, 18 Jun 2018 15:47:37 +0000
Message-ID: <42087.c398100982@nixpkgs.nixlore.dev>
In-Reply-To: <42087@nixpkgs.nixlore.dev>
References: <42087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42087#issuecomment-398100982
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After more thought, I think the correct course of action is:

- Setting `scsi_mod.scan=sync` on the kernel command line, for both stable and unstable. I'll test if this works, and supply a patch later today if it does.

- Longer-term, using systemd device units to wait for the precise devices needed. The "longer" term will likely just be a day or two, but I don't think we should backport *this* patch, as it implies an interface change. We can use `lsblk -fJ` to get the exact devices needed, but this can't be run at build time -- the build might be happening on a different computer. So it has to go in nixos-generate-config.

Closing this PR, for now.
