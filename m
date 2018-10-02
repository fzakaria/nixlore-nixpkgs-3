From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] theme-obsidian2: fix theme name in index.theme
Date: Tue, 02 Oct 2018 11:22:49 +0000
Message-ID: <47661.c426238014@nixpkgs.nixlore.dev>
In-Reply-To: <47661@nixpkgs.nixlore.dev>
References: <47661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47661#issuecomment-426238014
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47661&attempt_id=3f24affd-c50a-4faf-b81b-72107604cb78)

The following builds were skipped because they don't evaluate on x86_64-darwin: theme-obsidian2

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
