From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jbake: 2.5.1 -> 2.6.0
Date: Wed, 28 Mar 2018 12:59:20 +0000
Message-ID: <37997.c376877320@nixpkgs.nixlore.dev>
In-Reply-To: <37997@nixpkgs.nixlore.dev>
References: <37997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37997#issuecomment-376877320
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37997&attempt_id=04e6696a-d8b0-4ae2-801a-302c99e45832)

The following builds were skipped because they don't evaluate on aarch64-linux: jbake

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
