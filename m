From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nwjs-sdk: init at 0.33.4
Date: Fri, 24 Aug 2018 16:08:38 +0000
Message-ID: <45320.c415806085@nixpkgs.nixlore.dev>
In-Reply-To: <45320@nixpkgs.nixlore.dev>
References: <45320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45320#issuecomment-415806085
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45320&attempt_id=7081b37f-c6fb-4cc4-8817-283ed32cddf9)

The following builds were skipped because they don't evaluate on aarch64-linux: nwjs, nwjs-sdk

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
