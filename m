From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Openclonk 8.1
Date: Tue, 10 Apr 2018 09:09:57 +0000
Message-ID: <37908.c380029674@nixpkgs.nixlore.dev>
In-Reply-To: <37908@nixpkgs.nixlore.dev>
References: <37908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37908#issuecomment-380029674
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37908&attempt_id=452beaf5-2f7a-45f7-a8c5-2e5d73d403c8)

The following builds were skipped because they don't evaluate on aarch64-linux: openclonk

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
