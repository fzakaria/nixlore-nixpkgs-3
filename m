From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rstudio: 1.1.442 -> 1.1.456
Date: Thu, 30 Aug 2018 14:35:24 +0000
Message-ID: <45781.c417342136@nixpkgs.nixlore.dev>
In-Reply-To: <45781@nixpkgs.nixlore.dev>
References: <45781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45781#issuecomment-417342136
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45781&attempt_id=77444bf1-58a7-4e19-b3ee-dc68b221039b)

The following builds were skipped because they don't evaluate on x86_64-darwin: rstudio

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
