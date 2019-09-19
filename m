From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] terra updates
Date: Thu, 19 Sep 2019 03:27:01 +0000
Message-ID: <69072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69072
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation

Updates to the latest Terra to fix a few bugs, and also includes a patch to automatically search `NIX_CFLAGS_COMPILE` for C compiler options. This means the following Terra program works out of the box (whereas you had to fix it before):
```lua
#! /usr/bin/env nix-shell
--[[
#! nix-shell -i terra -p terra glibc
--]]

C = terralib.includec("stdio.h")

-- The keyword 'terra' introduces a new Terra function.
terra hello(argc : int, argv : &rawstring)
  -- Here we call a C function from Terra
  C.printf("Hello, Terra!\n")
  return 0
end

hello:compile()
hello:printpretty(false)
hello:disas()
hello(0, nil)
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS

###### Notify maintainers

cc @jb55

---
GitHub: https://github.com/NixOS/nixpkgs/pull/69072
base-commit: 973366274450c63da36294a4118da7f2a4f0a956
