From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libminc: 2017-09-14 -> 2018-01-17
Date: Wed, 09 May 2018 23:40:33 +0000
Message-ID: <40244.c387907025@nixpkgs.nixlore.dev>
In-Reply-To: <40244@nixpkgs.nixlore.dev>
References: <40244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40244#issuecomment-387907025
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40244&attempt_id=71ed274a-16dd-44e6-9222-e868a4bd58aa)

The following builds were skipped because they don't evaluate on x86_64-darwin: libminc

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
