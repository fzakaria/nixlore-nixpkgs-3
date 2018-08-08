From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libx86emu: 1.14 -> 2.0
Date: Wed, 08 Aug 2018 21:07:27 +0000
Message-ID: <44757.c411552641@nixpkgs.nixlore.dev>
In-Reply-To: <44757@nixpkgs.nixlore.dev>
References: <44757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44757#issuecomment-411552641
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44757&attempt_id=91f44bb0-5316-48ac-bee4-95ae57f7d4d9)

The following builds were skipped because they don't evaluate on x86_64-darwin: libx86emu

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
