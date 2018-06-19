From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.eom: 1.20.0 -> 1.20.1
Date: Tue, 19 Jun 2018 19:33:17 +0000
Message-ID: <42262.c398518437@nixpkgs.nixlore.dev>
In-Reply-To: <42262@nixpkgs.nixlore.dev>
References: <42262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42262#issuecomment-398518437
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42262&attempt_id=1616f74b-c16d-41d3-8b11-48c8e7ba8e1b)

The following builds were skipped because they don't evaluate on x86_64-darwin: mate.eom

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
