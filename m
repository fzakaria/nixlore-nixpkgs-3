From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] h2o: 2.2.4 -> 2.2.5
Date: Wed, 06 Jun 2018 11:02:35 +0000
Message-ID: <41561.c395029635@nixpkgs.nixlore.dev>
In-Reply-To: <41561@nixpkgs.nixlore.dev>
References: <41561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41561#issuecomment-395029635
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41561&attempt_id=3c653967-756f-4c3b-8354-b7fe03c2c421)

The following builds were skipped because they don't evaluate on x86_64-darwin: h2o

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
