From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kcov: 34 -> 35
Date: Fri, 27 Apr 2018 22:14:05 +0000
Message-ID: <39624.c385107563@nixpkgs.nixlore.dev>
In-Reply-To: <39624@nixpkgs.nixlore.dev>
References: <39624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39624#issuecomment-385107563
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39624&attempt_id=efa6f4da-2f52-4847-a339-9e838745d8f7)

The following builds were skipped because they don't evaluate on x86_64-darwin: kcov

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
