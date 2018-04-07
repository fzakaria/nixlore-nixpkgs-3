From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] balsa: init at 2.5.5
Date: Sat, 07 Apr 2018 11:44:02 +0000
Message-ID: <38546.c379463505@nixpkgs.nixlore.dev>
In-Reply-To: <38546@nixpkgs.nixlore.dev>
References: <38546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38546#issuecomment-379463505
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38546&attempt_id=68883205-5477-43b6-ad0b-d3d2faa738ca)

The following builds were skipped because they don't evaluate on x86_64-darwin: balsa

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
