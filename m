From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtkwave: 3.3.91 -> 3.3.92
Date: Sun, 22 Jul 2018 01:09:20 +0000
Message-ID: <43940.c406833844@nixpkgs.nixlore.dev>
In-Reply-To: <43940@nixpkgs.nixlore.dev>
References: <43940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43940#issuecomment-406833844
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43940&attempt_id=fdf40a85-57c4-4006-b4d8-343f9985a199)

The following builds were skipped because they don't evaluate on x86_64-darwin: gtkwave

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
