From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwm-status: 1.1.1 -> 1.1.2
Date: Tue, 07 Aug 2018 14:08:18 +0000
Message-ID: <44609.c411069224@nixpkgs.nixlore.dev>
In-Reply-To: <44609@nixpkgs.nixlore.dev>
References: <44609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44609#issuecomment-411069224
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44609&attempt_id=d7fa11ea-6c67-4651-9f43-de977669a35f)

The following builds were skipped because they don't evaluate on x86_64-darwin: dwm-status

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
