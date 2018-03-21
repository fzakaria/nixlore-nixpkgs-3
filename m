From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.xf86videoati: 7.9.0 -> 18.0.1
Date: Wed, 21 Mar 2018 14:24:42 +0000
Message-ID: <37569.c374954918@nixpkgs.nixlore.dev>
In-Reply-To: <37569@nixpkgs.nixlore.dev>
References: <37569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37569#issuecomment-374954918
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37569&attempt_id=3e29e273-d493-4584-8db0-b2aa689996e6)

The following builds were skipped because they don't evaluate on x86_64-darwin: xorg.xf86videoati

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
