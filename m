From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] batctl: 2018.3 -> 2018.4
Date: Tue, 20 Nov 2018 04:03:41 +0000
Message-ID: <50826.c440130432@nixpkgs.nixlore.dev>
In-Reply-To: <50826@nixpkgs.nixlore.dev>
References: <50826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50826#issuecomment-440130432
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50826&attempt_id=d3a68cc5-ed16-43c0-bf66-b7c7cccb236b)

The following builds were skipped because they don't evaluate on x86_64-darwin: batctl

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
