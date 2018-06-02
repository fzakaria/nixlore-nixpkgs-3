From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freecad: 0.16.6712 -> 0.17
Date: Sat, 02 Jun 2018 18:20:34 +0000
Message-ID: <41139.c394106603@nixpkgs.nixlore.dev>
In-Reply-To: <41139@nixpkgs.nixlore.dev>
References: <41139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41139#issuecomment-394106603
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41139&attempt_id=38171a31-b520-415d-8a38-a477fce918f3)

The following builds were skipped because they don't evaluate on x86_64-darwin: medfile, freecad

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
