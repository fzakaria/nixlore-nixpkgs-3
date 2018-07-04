From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtv: 1.22.1 -> 1.23.0
Date: Wed, 04 Jul 2018 01:11:35 +0000
Message-ID: <42960.c402333842@nixpkgs.nixlore.dev>
In-Reply-To: <42960@nixpkgs.nixlore.dev>
References: <42960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42960#issuecomment-402333842
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42960&attempt_id=df72502c-f58a-405c-b09f-400644d68257)

The following builds were skipped because they don't evaluate on x86_64-darwin: rtv

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
