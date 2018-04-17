From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exim: 4.90.1 -> 4.91
Date: Tue, 17 Apr 2018 10:15:11 +0000
Message-ID: <39053.c381935138@nixpkgs.nixlore.dev>
In-Reply-To: <39053@nixpkgs.nixlore.dev>
References: <39053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39053#issuecomment-381935138
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39053&attempt_id=f9307ed5-ca91-4444-8764-8d47dac533c8)

The following builds were skipped because they don't evaluate on x86_64-darwin: exim

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
