From: "AveryLychee" <AveryLychee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: treesheets segfaults when built from source, but not when installed from cache
Date: Tue, 31 Jul 2018 12:06:49 +0000
Message-ID: <44259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44259
X-GitHub-Login: AveryLychee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

the treesheets application segfaults when built from source, but not when installed from the cache.

I discovered this as I was trying to update it to the latest version - which should be a relatively simple change, but even the version that is available on the nixos cache doesn't work when compiled from source.

I have contributed to treesheets, and recently built it on both Manjaro and Sabayon linux, so it's not an issue upstream.


### Steps to reproduce

1. `nix-env -iA nixos.treesheets`
2. run `treesheets`, it should open the program
3. `nix-env -f '/path/to/nixpkgs/source' --option binary-caches "" -iA treesheets`
4. run `treesheets`, it should output "treesheets terminated by signal SIGSEGV (Address boundary error)" (or perhaps a less descriptive error in a different shell)


## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.54, NixOS, 18.03.132847.aec217852f2 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44259
