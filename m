From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-applets: 1.20.0 -> 1.20.1
Date: Wed, 28 Mar 2018 11:12:25 +0000
Message-ID: <37987.c376849918@nixpkgs.nixlore.dev>
In-Reply-To: <37987@nixpkgs.nixlore.dev>
References: <37987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37987#issuecomment-376849918
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37987&attempt_id=4d0c4b51-accf-416a-8080-5f4ed4630e16)

The following builds were skipped because they don't evaluate on x86_64-darwin: mate.mate-applets

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
