From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parmetis: init at 4.0.3
Date: Thu, 13 Sep 2018 18:56:16 +0000
Message-ID: <46615.c421114691@nixpkgs.nixlore.dev>
In-Reply-To: <46615@nixpkgs.nixlore.dev>
References: <46615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46615#issuecomment-421114691
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46615&attempt_id=f84dc738-019b-4e10-84b4-46370c85ff21)

The following builds were skipped because they don't evaluate on x86_64-darwin: parmetis

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
