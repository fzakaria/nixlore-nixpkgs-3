From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x2goclient: qt4 -> qt5
Date: Sun, 20 May 2018 19:44:01 +0000
Message-ID: <40811.c390506282@nixpkgs.nixlore.dev>
In-Reply-To: <40811@nixpkgs.nixlore.dev>
References: <40811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40811#issuecomment-390506282
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40811&attempt_id=b02e176b-7664-40c6-964b-faa7fbb19c5d)

The following builds were skipped because they don't evaluate on x86_64-darwin: x2goclient

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
