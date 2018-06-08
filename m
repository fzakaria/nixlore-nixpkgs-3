From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxc: 3.0.0 -> 3.0.1
Date: Fri, 08 Jun 2018 11:03:58 +0000
Message-ID: <41672.c395727800@nixpkgs.nixlore.dev>
In-Reply-To: <41672@nixpkgs.nixlore.dev>
References: <41672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41672#issuecomment-395727800
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41672&attempt_id=aacf8bc2-f30f-43d6-a025-381939f80001)

The following builds were skipped because they don't evaluate on x86_64-darwin: lxc

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
