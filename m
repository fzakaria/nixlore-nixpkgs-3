From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tint2: 16.4 -> 16.6.1
Date: Thu, 20 Sep 2018 15:23:03 +0000
Message-ID: <46994.c423224971@nixpkgs.nixlore.dev>
In-Reply-To: <46994@nixpkgs.nixlore.dev>
References: <46994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46994#issuecomment-423224971
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46994&attempt_id=8fa38a36-7a49-40f4-8ee7-89959439d403)

The following builds were skipped because they don't evaluate on x86_64-darwin: tint2

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
