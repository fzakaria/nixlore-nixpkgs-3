From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udiskie: 1.7.3 -> 1.7.4
Date: Sun, 20 May 2018 18:42:37 +0000
Message-ID: <40830.c390502323@nixpkgs.nixlore.dev>
In-Reply-To: <40830@nixpkgs.nixlore.dev>
References: <40830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40830#issuecomment-390502323
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40830&attempt_id=8c6caff7-cab1-43d4-898b-2bee7f0c7b59)

The following builds were skipped because they don't evaluate on x86_64-darwin: python27Packages.udiskie

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
