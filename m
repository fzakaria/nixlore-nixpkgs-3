From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dolphin-emu: fix metadata (GPLv2 -> GPLv2+, http -> https)
Date: Mon, 15 Oct 2018 03:45:54 +0000
Message-ID: <48445.c429699851@nixpkgs.nixlore.dev>
In-Reply-To: <48445@nixpkgs.nixlore.dev>
References: <48445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48445#issuecomment-429699851
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48445&attempt_id=9aa6659b-a23d-41c0-83f8-90dd41070531)

The following builds were skipped because they don't evaluate on x86_64-darwin: dolphinEmu, dolphinEmuMaster

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
