From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shc: 3.9.6 -> 4.0.0
Date: Sun, 18 Nov 2018 09:18:56 +0000
Message-ID: <50565.c439678625@nixpkgs.nixlore.dev>
In-Reply-To: <50565@nixpkgs.nixlore.dev>
References: <50565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50565#issuecomment-439678625
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50565&attempt_id=f2a78207-6dcd-408c-bf63-6bcdadf0efee)

The following builds were skipped because they don't evaluate on x86_64-darwin: shc

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
