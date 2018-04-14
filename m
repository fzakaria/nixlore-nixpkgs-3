From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quakespasm, vkquake: enable userdirs support
Date: Sat, 14 Apr 2018 21:53:36 +0000
Message-ID: <38950.c381363159@nixpkgs.nixlore.dev>
In-Reply-To: <38950@nixpkgs.nixlore.dev>
References: <38950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38950#issuecomment-381363159
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38950&attempt_id=553091e0-8203-4c2e-b55a-6c3a6e2143f8)

The following builds were skipped because they don't evaluate on x86_64-darwin: quakespasm,, vkquake

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
