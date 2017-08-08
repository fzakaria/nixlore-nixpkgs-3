From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ipfs: "fusermount": executable file not found in $PATH
Date: Tue, 08 Aug 2017 03:00:13 +0000
Message-ID: <27414.c320836679@nixpkgs.nixlore.dev>
In-Reply-To: <27414@nixpkgs.nixlore.dev>
References: <27414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27414#issuecomment-320836679
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In your patch, I don't think `buildDepends` does anything outside of haskell packages. There's no strong typing in derivations, yet ;) AFAICT, adding `fuse` there only worked because some part of the build was smart enough to pick it up out of the path somehow. I think this fix is more correct (using makeWrapper):
https://github.com/elitak/nixpkgs/commit/5d9e9f5414d5b14af93250047c0a505eadc1c675
(If more appropriate, the PATH could be set in the system-wide wrapper constructed at ./nixos/modules/services/network-filesystems/ipfs.nix exclusively, but I think having fuse in both is better)

... but the problem is that it still will not mount because of some exit code returned by fusermount. I spent some time debugging and found that it's just a permissions problem with fuse. if you set `services.ipfs.user = "root";`, the mounting works fine. I don't know how best to address this in the nixos module, since I see no way to grant user ipfs permission to add this fuse mount. I'll have to dig into exactly how the permissions are mediated between processes. If I figure it out, I'll include it in a PR i'm prepping for the ipfs nixos module.
