From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] compactor: init at 0.11.0
Date: Sun, 25 Mar 2018 12:18:53 +0000
Message-ID: <37680.c375966141@nixpkgs.nixlore.dev>
In-Reply-To: <37680@nixpkgs.nixlore.dev>
References: <37680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37680#issuecomment-375966141
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37680&attempt_id=39da698e-1ed1-45a8-b940-a48ac4ecd447)

The following builds were skipped because they don't evaluate on x86_64-darwin: compactor

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
