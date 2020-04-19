From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/initrd-ssh: switch from Dropbear to OpenSSH
Date: Sun, 19 Apr 2020 03:52:26 +0000
Message-ID: <82603.c616021577@nixpkgs.nixlore.dev>
In-Reply-To: <82603@nixpkgs.nixlore.dev>
References: <82603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82603#issuecomment-616021577
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change has created many problems for me, especially when combined with nixops deployments; it smacks of fixing something that wasn't broken:
1. I've no secure way or desire to push state (private host keys) to remote machines
2. Old system profiles that are broken by a bad path persist in breaking the rebuilds until they are removed by `--delete-generations`
3. I haven't even tried to boot these initrds yet, but it sounds like others are having problem with the openssh process starting up reliably.

At least one of these should be possible, going forward:
1. Select between using Dropbear or OpenSSH in initrd
2. Auto-generate keys in OpenSSH
3. Wait for proper secret storage in the nix store to be finished (I'm unclear on the status of this)
4. Find a way to deterministically generate the host key at run-time from the hardware

I'm willing to accept the security risks of using Dropbear and auto-generated keys. As far as I understand, any key embedded in the initrd is prone to being compromised anyway, and only through using some HW-crypto TPM scheme with secure boot could it be significantly mitigated. Keeping unprivileged users away from the host key but not root is a distinction without a difference, for my purposes.

I may be missing something simple regarding nixops/nixstore and secrets, but my initial impression of these changes is that they add configuration and runtime complexity for no real benefit. Forcing users to add more lines to their configs to do the same thing as before is regressive, and should be avoided at all costs.
