From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Platform normalization
Date: Tue, 11 Apr 2017 15:52:45 +0000
Message-ID: <24610.c293308083@nixpkgs.nixlore.dev>
In-Reply-To: <24610@nixpkgs.nixlore.dev>
References: <24610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24610#issuecomment-293308083
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be honest I've never understood what `lib/systems.nix` etc. are for. Can anybody explain what the goal is?

If the goal is to provide a handful of properties of platforms, it would be simpler to just enumerate them, given that we only support something like 6 platforms. E.g.
```
platformProperties = {
  "i686-linux" = {
    is64Bit = false;
    execFormat = "elf";
    ...
  };
  "x86_64-darwin" = {
    is64Bit = true;
    execFormat = "macho";
    ...    
  };
}
```
Though some properties seem questionable. For example, why do we care whether a platform is 64 bit or big endian? (What do we even mean with 64 bit? LP64, LLP64, ...?)

The other thing I've never understood is why `pkgs/top-level/platforms.nix` (`nixpkgs/lib/systems/platforms.nix` in this PR) contains Linux kernel configuration. Kernel configuration should really be moved to `pkgs/os-specific/linux/kernel` (maybe just added to `common-config.nix`), and most can be eliminated (e.g. lines like `IPV6 m` are not platform-specific).
