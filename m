From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obsidian icon and gtk theme updates
Date: Mon, 01 Oct 2018 19:36:49 +0000
Message-ID: <47616.c426035375@nixpkgs.nixlore.dev>
In-Reply-To: <47616@nixpkgs.nixlore.dev>
References: <47616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47616#issuecomment-426035375
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47616&attempt_id=f9a37e13-1ed0-4e3f-84f7-073fbe5194d3)

The following builds were skipped because they don't evaluate on x86_64-darwin: iconpack-obsidian

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
