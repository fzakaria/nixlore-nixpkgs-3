From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-session-manager: 1.20.1 -> 1.21.0
Date: Fri, 07 Sep 2018 00:12:50 +0000
Message-ID: <46239.c419280526@nixpkgs.nixlore.dev>
In-Reply-To: <46239@nixpkgs.nixlore.dev>
References: <46239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46239#issuecomment-419280526
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46239&attempt_id=dd936b4e-c2c8-4c9f-a203-595cc1ad6d42)

The following builds were skipped because they don't evaluate on x86_64-darwin: mate.mate-session-manager

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
