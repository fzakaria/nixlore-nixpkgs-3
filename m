From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appstream: 0.12.2 -> 0.12.3
Date: Sat, 10 Nov 2018 17:29:54 +0000
Message-ID: <50196.c437600933@nixpkgs.nixlore.dev>
In-Reply-To: <50196@nixpkgs.nixlore.dev>
References: <50196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50196#issuecomment-437600933
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50196&attempt_id=231cbcca-d123-4b55-b7f2-dd6cb291d354)

The following builds were skipped because they don't evaluate on x86_64-darwin: appstream

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
