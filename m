From: "ts468" <ts468@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "nixos-rebuild build-vm-with-bootloader" fails
Date: Fri, 03 Mar 2017 18:24:36 +0000
Message-ID: <18783.c284031217@nixpkgs.nixlore.dev>
In-Reply-To: <18783@nixpkgs.nixlore.dev>
References: <18783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18783#issuecomment-284031217
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should be fixed in master: https://github.com/NixOS/nixpkgs/commit/0a8d9779c5b3bce15b252bb0f31c94744107ecf6

@globin: Maybe you want to cherry-pick it into 17.03?

@lbonn: For debugging the VM it might help to remove "-nographic" in https://github.com/NixOS/nixpkgs/blob/0a8d9779c5b3bce15b252bb0f31c94744107ecf6/nixos/modules/virtualisation/qemu-vm.nix#L136
