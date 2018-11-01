From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk: 2.22.2 -> 2.22.3
Date: Thu, 01 Nov 2018 23:37:16 +0000
Message-ID: <49570.c435222447@nixpkgs.nixlore.dev>
In-Reply-To: <49570@nixpkgs.nixlore.dev>
References: <49570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49570#issuecomment-435222447
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49570&attempt_id=3bace8e2-5e4d-4329-9113-1559cccccd1a)

The following builds were skipped because they don't evaluate on x86_64-darwin: webkitgtk222x

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
