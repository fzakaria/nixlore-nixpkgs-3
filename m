From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fish: fix completions patch
Date: Thu, 20 Feb 2020 06:41:52 +0000
Message-ID: <80456.c588635696@nixpkgs.nixlore.dev>
In-Reply-To: <80456@nixpkgs.nixlore.dev>
References: <80456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80456#issuecomment-588635696
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Repro:

```
echo '{ ... }: { programs.fish.enable = true; }' > fish-fail.nix
nixos-rebuild build-vm -I nixpkgs=$HOME/Projects/nixpkgs -I nixos-config=fish-fail.nix
```

If you cannot wait for the `nixos-rebuild` to finish, just look for something like

```
these derivations will be built:
  /nix/store/zj2n12p41jrmifr8rrz2af0rzdw5kcvh-fish_patched-completion-generator.drv
```

in the output and run `nix-build /nix/store/zj2n12p41jrmifr8rrz2af0rzdw5kcvh-fish_patched-completion-generator.drv`.
