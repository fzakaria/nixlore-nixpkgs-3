From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python36Packages.qtconsole: 4.4.2 -> 4.4.3
Date: Sun, 18 Nov 2018 21:06:12 +0000
Message-ID: <50590.c439725847@nixpkgs.nixlore.dev>
In-Reply-To: <50590@nixpkgs.nixlore.dev>
References: <50590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50590#issuecomment-439725847
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50590&attempt_id=d27dc681-fa8e-499e-b93f-f44bad25628e)

The following builds were skipped because they don't evaluate on x86_64-darwin: python36Packages.qtconsole

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
