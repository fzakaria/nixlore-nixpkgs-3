From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freewheeling: 0.6.2 -> 0.6.4
Date: Sat, 07 Apr 2018 17:26:27 +0000
Message-ID: <38560.c379485709@nixpkgs.nixlore.dev>
In-Reply-To: <38560@nixpkgs.nixlore.dev>
References: <38560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38560#issuecomment-379485709
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38560&attempt_id=e253fc8c-6d40-4348-bc9b-6cbe45c9841c)

The following builds were skipped because they don't evaluate on x86_64-darwin: freewheeling

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
