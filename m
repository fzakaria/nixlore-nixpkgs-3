From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.deepin-image-viewer: 1.2.23 -> 1.3.0
Date: Sat, 10 Nov 2018 10:22:32 +0000
Message-ID: <50154.c437573660@nixpkgs.nixlore.dev>
In-Reply-To: <50154@nixpkgs.nixlore.dev>
References: <50154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50154#issuecomment-437573660
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50154&attempt_id=30cc741c-5be5-4667-8a01-282257e2161a)

The following builds were skipped because they don't evaluate on x86_64-darwin: deepin.deepin-image-viewer

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
