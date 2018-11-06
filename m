From: "pmiddend" <pmiddend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-generate-config fails without swap
Date: Tue, 06 Nov 2018 13:57:43 +0000
Message-ID: <49826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49826
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm reporting this for a friend of mine who wanted to install NixOS and ran into this issue. I hope that's okay.

The problem is: `nixos-generate-config` fails if you have `CONFIG_SWAP=n` in your host's kernel config (which, I think, is reasonable if you're compiling it yourself and don't need swap). I took a cursory look into `nixos-generate-config.pl` and saw that it reads from `/proc/swaps`. This fails, apparently, because the file doesn't exist on systems without swap support.

Can this be easily fixed by assuming there are no swap devices if the file cannot be found?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/49826
