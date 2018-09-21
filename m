From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rage: revert to using default patched pkg-config
Date: Fri, 21 Sep 2018 13:37:40 +0000
Message-ID: <47125.c423533590@nixpkgs.nixlore.dev>
In-Reply-To: <47125@nixpkgs.nixlore.dev>
References: <47125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47125#issuecomment-423533590
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47125&attempt_id=32540e38-1bff-469e-ae3c-a126bbd249ad)

The following builds were skipped because they don't evaluate on x86_64-darwin: enlightenment.rage

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
