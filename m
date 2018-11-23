From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uriparser: Enable cross-compilation
Date: Fri, 23 Nov 2018 09:51:46 +0000
Message-ID: <50937.c441196192@nixpkgs.nixlore.dev>
In-Reply-To: <50937@nixpkgs.nixlore.dev>
References: <50937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50937#issuecomment-441196192
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50937&attempt_id=04d2819e-15c9-47d1-8127-7dd454134026)

The following builds were skipped because they don't evaluate on x86_64-darwin: pkgsCross.aarch64-multiplatform.uriparser

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
