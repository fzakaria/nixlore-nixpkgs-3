From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leatherman: 1.4.1 -> 1.4.2
Date: Sun, 24 Jun 2018 06:13:14 +0000
Message-ID: <42496.c399732311@nixpkgs.nixlore.dev>
In-Reply-To: <42496@nixpkgs.nixlore.dev>
References: <42496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42496#issuecomment-399732311
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42496&attempt_id=084f3e0b-1097-46d9-98fa-7a03b8bfb576)

The following builds were skipped because they don't evaluate on x86_64-darwin: leatherman

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
