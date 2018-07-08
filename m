From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-user-guide: 1.20.1 -> 1.21.0
Date: Sun, 08 Jul 2018 04:52:35 +0000
Message-ID: <43173.c403262333@nixpkgs.nixlore.dev>
In-Reply-To: <43173@nixpkgs.nixlore.dev>
References: <43173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43173#issuecomment-403262333
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43173&attempt_id=e303349e-4a89-4942-b1f1-90b2bd8a18d9)

The following builds were skipped because they don't evaluate on x86_64-darwin: mate.mate-user-guide

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
