From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bulletml: fix build failure due to -Wformat-security
Date: Sat, 02 Jun 2018 08:43:07 +0000
Message-ID: <41387.c394070645@nixpkgs.nixlore.dev>
In-Reply-To: <41387@nixpkgs.nixlore.dev>
References: <41387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41387#issuecomment-394070645
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41387&attempt_id=f2be1a7b-e6c8-464b-99b6-15640d3aac54)

The following builds were skipped because they don't evaluate on x86_64-darwin: bulletml

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
