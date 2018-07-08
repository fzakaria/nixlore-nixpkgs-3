From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jgmenu: 1.0 -> 1.1
Date: Sun, 08 Jul 2018 06:46:39 +0000
Message-ID: <43189.c403266648@nixpkgs.nixlore.dev>
In-Reply-To: <43189@nixpkgs.nixlore.dev>
References: <43189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43189#issuecomment-403266648
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43189&attempt_id=1d1c44eb-e793-4077-9848-2651ddf29502)

The following builds were skipped because they don't evaluate on x86_64-darwin: jgmenu

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
