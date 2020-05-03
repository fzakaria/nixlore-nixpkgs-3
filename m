From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/grub: support initrd secrets
Date: Sun, 03 May 2020 05:13:26 +0000
Message-ID: <85418.c623055350@nixpkgs.nixlore.dev>
In-Reply-To: <85418@nixpkgs.nixlore.dev>
References: <85418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85418#issuecomment-623055350
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Like @emilazy said, that sounds like an issue with the current initrd secrets implementation, not specific to GRUB.

> If the former, we should maybe just ditch the advice to `rm` it to save people problems rolling back.

The documentation doesn't currently suggest that users delete the initrd file. I think rollbacks (ie. `nixos-rebuild switch --rollback`) will still work as long as the initrd file still exists, depending on whether `nixos-rebuild` runs the bootloader install script in that case. If you directly boot into an older generation, the extra initrd will be missing. There is really no way to fix this, because there is no way to know what initrd file was configured for an older generation.
