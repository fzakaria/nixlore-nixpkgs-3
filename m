From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] todoman: 3.4.0 -> 3.4.1
Date: Sat, 27 Oct 2018 17:00:46 +0000
Message-ID: <49277.c433637404@nixpkgs.nixlore.dev>
In-Reply-To: <49277@nixpkgs.nixlore.dev>
References: <49277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49277#issuecomment-433637404
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49277&attempt_id=a7a2d548-5e1b-4a7a-8ad9-faacee525565)

The following builds were skipped because they don't evaluate on x86_64-darwin: todoman

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
