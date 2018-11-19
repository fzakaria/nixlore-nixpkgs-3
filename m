From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.deepin-terminal: 3.0.10 -> 3.0.10.2
Date: Mon, 19 Nov 2018 21:52:14 +0000
Message-ID: <50791.c440054708@nixpkgs.nixlore.dev>
In-Reply-To: <50791@nixpkgs.nixlore.dev>
References: <50791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50791#issuecomment-440054708
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50791&attempt_id=4d8ddc00-ac81-4a01-8c0b-aa72f453da52)

The following builds were skipped because they don't evaluate on x86_64-darwin: deepin.deepin-terminal

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
