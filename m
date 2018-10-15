From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin-wm: init at 1.9.32
Date: Mon, 15 Oct 2018 14:01:38 +0000
Message-ID: <48465.c429864066@nixpkgs.nixlore.dev>
In-Reply-To: <48465@nixpkgs.nixlore.dev>
References: <48465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48465#issuecomment-429864066
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48465&attempt_id=8c5152ce-f659-4f13-aadf-050569bdb32f)

The following builds were skipped because they don't evaluate on x86_64-darwin: deepin.deepin-wm

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
