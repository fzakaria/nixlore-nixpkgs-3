From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pagemon: 0.01.12 -> 0.01.13
Date: Tue, 19 Jun 2018 11:46:24 +0000
Message-ID: <42225.c398370634@nixpkgs.nixlore.dev>
In-Reply-To: <42225@nixpkgs.nixlore.dev>
References: <42225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42225#issuecomment-398370634
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42225&attempt_id=7a7bfdaa-c7d0-4c79-8c81-ce284fbf2e58)

The following builds were skipped because they don't evaluate on x86_64-darwin: pagemon

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
