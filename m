From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dolphin-emu: fix metadata (GPLv2 -> GPLv2+, http -> https)
Date: Mon, 15 Oct 2018 03:46:24 +0000
Message-ID: <48445.c429699940@nixpkgs.nixlore.dev>
In-Reply-To: <48445@nixpkgs.nixlore.dev>
References: <48445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48445#issuecomment-429699940
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48445&attempt_id=ad1a4a92-2ad0-4cff-a4c7-d9ed8aeede3c)

The following builds were skipped because they don't evaluate on aarch64-linux: dolphinEmu, dolphinEmuMaster

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
