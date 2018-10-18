From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eternal-terminal: 4.1.2 -> 5.1.6.
Date: Thu, 18 Oct 2018 00:16:15 +0000
Message-ID: <48648.c430832515@nixpkgs.nixlore.dev>
In-Reply-To: <48648@nixpkgs.nixlore.dev>
References: <48648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48648#issuecomment-430832515
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48648&attempt_id=b3e559a6-c58b-431c-a152-3672d90e3e96)

The following builds were skipped because they don't evaluate on x86_64-darwin: eternal-terminal

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
