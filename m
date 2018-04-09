From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flint: Always create proper so file, support blas
Date: Mon, 09 Apr 2018 06:20:00 +0000
Message-ID: <38120.c379645847@nixpkgs.nixlore.dev>
In-Reply-To: <38120@nixpkgs.nixlore.dev>
References: <38120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38120#issuecomment-379645847
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38120&attempt_id=46e05697-a43b-47b9-8a49-7fc2542973c8)

The following builds were skipped because they don't evaluate on x86_64-darwin: arb

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
