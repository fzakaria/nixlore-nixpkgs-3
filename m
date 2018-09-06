From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libngspice: 26 -> 28
Date: Thu, 06 Sep 2018 23:04:18 +0000
Message-ID: <46225.c419269408@nixpkgs.nixlore.dev>
In-Reply-To: <46225@nixpkgs.nixlore.dev>
References: <46225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46225#issuecomment-419269408
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46225&attempt_id=1b5b0963-ef33-4060-8fa3-489b5914ab04)

The following builds were skipped because they don't evaluate on x86_64-darwin: libngspice

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
