From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub2: extend platforms to include all linux
Date: Mon, 26 Mar 2018 21:07:40 +0000
Message-ID: <37894.c376312044@nixpkgs.nixlore.dev>
In-Reply-To: <37894@nixpkgs.nixlore.dev>
References: <37894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37894#issuecomment-376312044
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37894&attempt_id=6328bcac-575d-4f12-b6e0-ce0327f874fc)

The following builds were skipped because they don't evaluate on x86_64-darwin: grub2

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
