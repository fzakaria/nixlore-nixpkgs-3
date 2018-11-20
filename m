From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atari800: 3.1.0 -> 4.0.0
Date: Tue, 20 Nov 2018 02:29:52 +0000
Message-ID: <50816.c440114799@nixpkgs.nixlore.dev>
In-Reply-To: <50816@nixpkgs.nixlore.dev>
References: <50816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50816#issuecomment-440114799
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50816&attempt_id=04b782ca-ef34-4d87-8746-7d13718f6ffb)

The following builds were skipped because they don't evaluate on x86_64-darwin: atari800

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
