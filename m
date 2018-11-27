From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radare2: 3.0.1 -> 3.1.0
Date: Tue, 27 Nov 2018 16:06:14 +0000
Message-ID: <51116.c442114999@nixpkgs.nixlore.dev>
In-Reply-To: <51116@nixpkgs.nixlore.dev>
References: <51116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51116#issuecomment-442114999
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51116&attempt_id=1983b505-c38e-4f49-83c7-7b14d03ef849)

The following builds were skipped because they don't evaluate on x86_64-darwin: radare2

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
