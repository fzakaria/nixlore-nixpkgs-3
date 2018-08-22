From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navit: svn-5576 -> 0.5.1
Date: Wed, 22 Aug 2018 11:41:46 +0000
Message-ID: <45465.c415003588@nixpkgs.nixlore.dev>
In-Reply-To: <45465@nixpkgs.nixlore.dev>
References: <45465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45465#issuecomment-415003588
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45465&attempt_id=4323175e-7339-4d1a-a700-e6ec9237d9d1)

The following builds were skipped because they don't evaluate on x86_64-darwin: navit

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
