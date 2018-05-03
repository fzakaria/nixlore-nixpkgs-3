From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] theme-obsidian2: init at 2.5
Date: Thu, 03 May 2018 18:37:12 +0000
Message-ID: <39939.c386395108@nixpkgs.nixlore.dev>
In-Reply-To: <39939@nixpkgs.nixlore.dev>
References: <39939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39939#issuecomment-386395108
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39939&attempt_id=8754fab9-524f-4ff4-ab9f-f2ad5ba103e2)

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
