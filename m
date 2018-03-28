From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tachyon: 0.98.9 -> 0.99b2
Date: Wed, 28 Mar 2018 05:20:18 +0000
Message-ID: <37959.c376764876@nixpkgs.nixlore.dev>
In-Reply-To: <37959@nixpkgs.nixlore.dev>
References: <37959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37959#issuecomment-376764876
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37959&attempt_id=5ae619f7-a283-49c2-a392-36610f5a0e7c)

The following builds were skipped because they don't evaluate on x86_64-darwin: tachyon

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
