From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openscenegraph: 3.6.2 -> 3.6.3
Date: Fri, 02 Nov 2018 12:24:05 +0000
Message-ID: <49641.c435361488@nixpkgs.nixlore.dev>
In-Reply-To: <49641@nixpkgs.nixlore.dev>
References: <49641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49641#issuecomment-435361488
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49641&attempt_id=90627300-fc1d-42c2-8f45-16adaa0c01b8)

The following builds were skipped because they don't evaluate on x86_64-darwin: openmw

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
