From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foo2zjs: 20171202 -> 20180519
Date: Wed, 18 Jul 2018 22:43:55 +0000
Message-ID: <43775.c406097008@nixpkgs.nixlore.dev>
In-Reply-To: <43775@nixpkgs.nixlore.dev>
References: <43775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43775#issuecomment-406097008
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43775&attempt_id=494df3ca-a78b-42d7-a8d9-c3f17db98791)

The following builds were skipped because they don't evaluate on x86_64-darwin: foo2zjs

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
