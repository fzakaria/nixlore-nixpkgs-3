From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnubg: 1.06.001 -> 1.06.002
Date: Fri, 17 Aug 2018 09:57:39 +0000
Message-ID: <45228.c413817985@nixpkgs.nixlore.dev>
In-Reply-To: <45228@nixpkgs.nixlore.dev>
References: <45228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45228#issuecomment-413817985
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45228&attempt_id=95bbca07-f1a7-4fc6-9bb0-828fd03da9fd)

The following builds were skipped because they don't evaluate on x86_64-darwin: gnubg

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
