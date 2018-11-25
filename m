From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordic: 1.2.1 -> 1.3.0
Date: Sun, 25 Nov 2018 18:40:48 +0000
Message-ID: <51038.c441462331@nixpkgs.nixlore.dev>
In-Reply-To: <51038@nixpkgs.nixlore.dev>
References: <51038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51038#issuecomment-441462331
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51038&attempt_id=4d54c729-1977-4ea3-a728-6ebc97af14e6)

The following builds were skipped because they don't evaluate on x86_64-darwin: nordic

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
