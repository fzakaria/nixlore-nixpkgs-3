From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uftrace: 0.9 -> 0.9.1
Date: Sun, 11 Nov 2018 10:36:00 +0000
Message-ID: <50228.c437659062@nixpkgs.nixlore.dev>
In-Reply-To: <50228@nixpkgs.nixlore.dev>
References: <50228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50228#issuecomment-437659062
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50228&attempt_id=ef9522c3-ad1c-48bf-9aef-1619dae21895)

The following builds were skipped because they don't evaluate on x86_64-darwin: uftrace

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
