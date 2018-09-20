From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] earlyoom: 0.11 -> 1.1
Date: Thu, 20 Sep 2018 22:51:42 +0000
Message-ID: <47071.c423359540@nixpkgs.nixlore.dev>
In-Reply-To: <47071@nixpkgs.nixlore.dev>
References: <47071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47071#issuecomment-423359540
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47071&attempt_id=0980474f-7675-4f88-8cc4-a86bb2c50ee4)

The following builds were skipped because they don't evaluate on x86_64-darwin: earlyoom

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
