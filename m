From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/grub: support initrd secrets
Date: Sat, 18 Apr 2020 21:56:41 +0000
Message-ID: <85418.c615957486@nixpkgs.nixlore.dev>
In-Reply-To: <85418@nixpkgs.nixlore.dev>
References: <85418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85418#issuecomment-615957486
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It still fails. I don't know what the problem is, and I don't have an clue on where to start debugging.

The /boot/kernels directory contians an `<hash>-initrd-secrets` file, but this initrd is use by 3 generations bevore.

The log output I get from the `nixos-rebuild switch ...` command is:
```
updating GRUB 2 menu...
4 blocks
4 blocks
4 blocks
4 blocks
4 blocks
4 blocks
failed to move initrd secrets into place
```
The non initrd-secrets machine is still building, will post if it also fails tomorrow.
