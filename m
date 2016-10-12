From: "djvdorp" <djvdorp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Exec format error when trying to switch NixOS (16.09) architecture
Date: Wed, 12 Oct 2016 05:58:23 +0000
Message-ID: <19471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19471
X-GitHub-Login: djvdorp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Since I found out that the `i686-linux` NixOS version (16.09) has quite a lot less pre-built binary available (thanks to [this post](https://www.reddit.com/r/NixOS/comments/3n9px2/how_to_list_binaries_packages_under_nixos/)), and this specific machine supports `x86_64-linux`, I decided to try to switch architecture. 

When doing this, I am getting an error, likely because I am doing something wrong, but then what is the proper way to switch from i686 to x86_64? 

The error seems to be thrown because it is trying to do something with x86_64 binaries already, while the system (and kernel) is still booted in i686 mode? The only information related to this I could find was [this message](http://lists.science.uu.nl/pipermail/nix-dev/2014-April/013085.html).
### Steps to reproduce
1. Change `nixpkgs.system` from `i686-linux` to `x86_64-linux` (see: https://github.com/djvdorp/nc110-nixos/commit/ed7a57258944ed886697a7e53660867a0dda81f4)
2. Run `nixos-rebuild switch`.
3. Get error: `[..]/nix-instantiate: cannot execute binary file: Exec format error`
## Technical details
- System: `16.09.680.4e14fd5 (Flounder)`
- Nix version: `nix-env (Nix) 1.11.4`
- Nixpkgs version: `16.09.741.354fd37`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19471
