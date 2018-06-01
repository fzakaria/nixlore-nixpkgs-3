From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scite: 3.7.5 -> 4.0.5
Date: Fri, 01 Jun 2018 10:16:52 +0000
Message-ID: <41345.c393838122@nixpkgs.nixlore.dev>
In-Reply-To: <41345@nixpkgs.nixlore.dev>
References: <41345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41345#issuecomment-393838122
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41345&attempt_id=6c5de7cc-c6c3-4750-863f-646c74b6f06a)

The following builds were skipped because they don't evaluate on x86_64-darwin: scite

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
