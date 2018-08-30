From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minizinc: 2.1.7 -> 2.2.0
Date: Thu, 30 Aug 2018 21:43:38 +0000
Message-ID: <45816.c417476756@nixpkgs.nixlore.dev>
In-Reply-To: <45816@nixpkgs.nixlore.dev>
References: <45816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45816#issuecomment-417476756
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45816&attempt_id=3d6673d5-f31e-4da8-a889-0f22420ab05f)

The following builds were skipped because they don't evaluate on x86_64-darwin: minizinc

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
