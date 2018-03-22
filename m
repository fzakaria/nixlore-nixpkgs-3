From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kid3: 3.5.1 -> 3.6.0
Date: Thu, 22 Mar 2018 21:23:14 +0000
Message-ID: <37660.c375462013@nixpkgs.nixlore.dev>
In-Reply-To: <37660@nixpkgs.nixlore.dev>
References: <37660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37660#issuecomment-375462013
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37660&attempt_id=f6e96aec-df2d-4f0a-b724-f62ffd68a115)

The following builds were skipped because they don't evaluate on x86_64-darwin: kid3

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
