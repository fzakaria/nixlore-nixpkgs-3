From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eternal-terminal: 5.1.6 -> 5.1.7.
Date: Thu, 25 Oct 2018 19:32:13 +0000
Message-ID: <49114.c433177214@nixpkgs.nixlore.dev>
In-Reply-To: <49114@nixpkgs.nixlore.dev>
References: <49114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49114#issuecomment-433177214
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49114&attempt_id=f60929e2-1716-4251-a08b-15b8404204d5)

The following builds were skipped because they don't evaluate on x86_64-darwin: eternal-terminal

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
