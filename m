From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/grub: support initrd secrets
Date: Sun, 28 Jun 2020 19:07:24 +0000
Message-ID: <85418.c650808424@nixpkgs.nixlore.dev>
In-Reply-To: <85418@nixpkgs.nixlore.dev>
References: <85418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85418#issuecomment-650808424
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The second commit also causes the `initrd-network-ssh` test to fail. It looks like the secret is not copied into the initramfs.
This can be seen e.g. in the output of [this hydra build](https://hydra.nixos.org/build/123367116):
```
server # chmod: /etc/ssh/sh_host_ed25519_key: No such file or directory
server # Unable to load host key: /etc/ssh/sh_host_ed25519_key
server # sshd: no hostkeys available -- exiting.
```
