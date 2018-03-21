From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] translate-shell: 0.9.6.6 -> 0.9.6.7
Date: Wed, 21 Mar 2018 11:10:00 +0000
Message-ID: <37549.c374902665@nixpkgs.nixlore.dev>
In-Reply-To: <37549@nixpkgs.nixlore.dev>
References: <37549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37549#issuecomment-374902665
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37549&attempt_id=dc4b32f6-07b3-40c5-a52e-8d591c667018)

The following builds were skipped because they don't evaluate on aarch64-linux: translate-shell

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
