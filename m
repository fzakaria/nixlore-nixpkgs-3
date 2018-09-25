From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-compute-engine: 20180510 -> 20180905
Date: Tue, 25 Sep 2018 22:30:50 +0000
Message-ID: <47372.c424523458@nixpkgs.nixlore.dev>
In-Reply-To: <47372@nixpkgs.nixlore.dev>
References: <47372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47372#issuecomment-424523458
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47372&attempt_id=86d8b73f-ef15-4fa3-aacb-2acd46df4a15)

The following builds were skipped because they don't evaluate on x86_64-darwin: google-compute-engine

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
