From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ahoviewer: 1.5.0 -> 1.6.4
Date: Mon, 29 Oct 2018 10:54:22 +0000
Message-ID: <49307.c433867709@nixpkgs.nixlore.dev>
In-Reply-To: <49307@nixpkgs.nixlore.dev>
References: <49307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49307#issuecomment-433867709
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49307&attempt_id=99c743a8-2eb4-46f3-97dc-0232343f5f59)

The following builds were skipped because they don't evaluate on x86_64-darwin: ahoviewer

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
