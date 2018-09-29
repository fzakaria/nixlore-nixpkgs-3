From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upower: 0.99.7 -> 0.99.8
Date: Sat, 29 Sep 2018 16:16:59 +0000
Message-ID: <47527.c425656780@nixpkgs.nixlore.dev>
In-Reply-To: <47527@nixpkgs.nixlore.dev>
References: <47527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47527#issuecomment-425656780
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47527&attempt_id=eea99e7f-6b8a-45c6-a119-41695431ad76)

The following builds were skipped because they don't evaluate on x86_64-darwin: upower

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
