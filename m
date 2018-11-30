From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] balsa: switch from enchant to gtkspell3
Date: Fri, 30 Nov 2018 21:45:31 +0000
Message-ID: <51254.c443349128@nixpkgs.nixlore.dev>
In-Reply-To: <51254@nixpkgs.nixlore.dev>
References: <51254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51254#issuecomment-443349128
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51254&attempt_id=241f00d8-bb8f-49f4-ac8e-35caf7a73898)

The following builds were skipped because they don't evaluate on x86_64-darwin: balsa

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
