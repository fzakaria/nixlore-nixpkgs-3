From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] run-scaled: init at 2018-06-03
Date: Fri, 03 Aug 2018 15:08:27 +0000
Message-ID: <44385.c410283250@nixpkgs.nixlore.dev>
In-Reply-To: <44385@nixpkgs.nixlore.dev>
References: <44385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44385#issuecomment-410283250
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44385&attempt_id=ec371de8-fa95-4107-9b85-e978855d13eb)

The following builds were skipped because they don't evaluate on x86_64-darwin: run-scaled

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
