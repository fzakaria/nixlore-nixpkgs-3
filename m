From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] john: build with recent gcc
Date: Thu, 03 May 2018 14:40:34 +0000
Message-ID: <39929.c386318925@nixpkgs.nixlore.dev>
In-Reply-To: <39929@nixpkgs.nixlore.dev>
References: <39929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39929#issuecomment-386318925
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39929&attempt_id=42e39a06-3dc1-4f2e-bf41-c938d5a7c35f)

The following builds were skipped because they don't evaluate on x86_64-darwin: john

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
