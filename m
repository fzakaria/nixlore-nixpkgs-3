From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] singular: 4.1.1p1 -> 4.1.1p2
Date: Mon, 23 Jul 2018 10:37:03 +0000
Message-ID: <43853.c407014346@nixpkgs.nixlore.dev>
In-Reply-To: <43853@nixpkgs.nixlore.dev>
References: <43853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43853#issuecomment-407014346
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43853&attempt_id=bdaa3e55-4167-483e-b2b8-2d7404b7f6ca)

The following builds were skipped because they don't evaluate on x86_64-darwin: singular

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
