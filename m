From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtkwave: 3.3.92 -> 3.3.93
Date: Fri, 17 Aug 2018 09:19:38 +0000
Message-ID: <45220.c413808507@nixpkgs.nixlore.dev>
In-Reply-To: <45220@nixpkgs.nixlore.dev>
References: <45220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45220#issuecomment-413808507
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45220&attempt_id=857798a7-7f62-402b-adbd-dbbf2218be5c)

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
