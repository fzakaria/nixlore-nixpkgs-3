From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caprice32: unstable-2018-02-10 -> unstable-2018-03-05
Date: Sat, 04 Aug 2018 19:17:05 +0000
Message-ID: <44462.c410471603@nixpkgs.nixlore.dev>
In-Reply-To: <44462@nixpkgs.nixlore.dev>
References: <44462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44462#issuecomment-410471603
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44462&attempt_id=faf1c2dd-31fd-477c-b17b-9bf9fddeb2f3)

The following builds were skipped because they don't evaluate on x86_64-darwin: caprice32

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
