From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bzflag: 2.4.12 -> 2.4.14
Date: Mon, 07 May 2018 15:47:47 +0000
Message-ID: <40126.c387109101@nixpkgs.nixlore.dev>
In-Reply-To: <40126@nixpkgs.nixlore.dev>
References: <40126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40126#issuecomment-387109101
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40126&attempt_id=30429028-6134-4546-a749-0ba8d5111ebf)

The following builds were skipped because they don't evaluate on x86_64-darwin: bzflag

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
