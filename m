From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electrum: fix sha256 for 3.2.3
Date: Sun, 28 Oct 2018 07:00:11 +0000
Message-ID: <49322.c433681496@nixpkgs.nixlore.dev>
In-Reply-To: <49322@nixpkgs.nixlore.dev>
References: <49322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49322#issuecomment-433681496
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49322&attempt_id=f42d4828-a9cf-4f17-a2cc-fc5d319f6919)

The following builds were skipped because they don't evaluate on x86_64-darwin: electrum

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
