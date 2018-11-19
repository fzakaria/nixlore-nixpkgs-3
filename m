From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minizinc: 2.2.1 -> 2.2.3
Date: Mon, 19 Nov 2018 07:58:19 +0000
Message-ID: <50684.c439802325@nixpkgs.nixlore.dev>
In-Reply-To: <50684@nixpkgs.nixlore.dev>
References: <50684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50684#issuecomment-439802325
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50684&attempt_id=4fb1e468-9141-4d2d-b49d-c4897b0804af)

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
