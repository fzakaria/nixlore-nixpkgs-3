From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krita: fix incorrect sha256
Date: Sat, 24 Mar 2018 09:49:05 +0000
Message-ID: <37728.c375862196@nixpkgs.nixlore.dev>
In-Reply-To: <37728@nixpkgs.nixlore.dev>
References: <37728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37728#issuecomment-375862196
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37728&attempt_id=3490ed5e-11d0-4202-8073-fdf55f2d27ea)

The following builds were skipped because they don't evaluate on x86_64-darwin: krita

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
