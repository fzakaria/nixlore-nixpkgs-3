From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] debian-devscripts: add dpkg to PATH
Date: Sun, 25 Mar 2018 09:20:07 +0000
Message-ID: <37755.c375956484@nixpkgs.nixlore.dev>
In-Reply-To: <37755@nixpkgs.nixlore.dev>
References: <37755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37755#issuecomment-375956484
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37755&attempt_id=670a02b5-9463-4e0a-aedf-082db99f7594)

The following builds were skipped because they don't evaluate on x86_64-darwin: debian-devscripts

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
