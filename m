From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nix doesn't like the hardened profile
Date: Tue, 02 Jul 2019 00:05:36 +0000
Message-ID: <64078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64078
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
While trying the `<nixos/profiles/hardened.nix>`,I've found that using the
graphene-hardened allocator will make nix `error:out of memory` if the evaluated expression is big enough.

### Steps to reproduce
- Add `environment.memoryAllocator.provider="graphene-hardened";` to `configuration.nix`
-`nixos-rebuild switch&&reboot`
- Following `nixos-rebuild` will fail with `error:out of memory`

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/64078
