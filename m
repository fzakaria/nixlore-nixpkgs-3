From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddcutil: 0.9.0 -> 0.9.1
Date: Fri, 08 Jun 2018 18:06:13 +0000
Message-ID: <41719.c395842197@nixpkgs.nixlore.dev>
In-Reply-To: <41719@nixpkgs.nixlore.dev>
References: <41719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41719#issuecomment-395842197
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41719&attempt_id=436fcb0c-ea5f-47f6-a394-42385c163b60)

The following builds were skipped because they don't evaluate on x86_64-darwin: ddcutil

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
