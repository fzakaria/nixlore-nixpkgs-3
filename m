From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] st: remove unused build inputs, drop wrapper
Date: Wed, 03 Oct 2018 09:15:20 +0000
Message-ID: <47724.c426566618@nixpkgs.nixlore.dev>
In-Reply-To: <47724@nixpkgs.nixlore.dev>
References: <47724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47724#issuecomment-426566618
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47724&attempt_id=566e4d0e-442f-41cd-8f29-542e733749b1)

The following builds were skipped because they don't evaluate on x86_64-darwin: st

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
