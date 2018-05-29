From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] racket: use proper uname, allow for unix sockets
Date: Tue, 29 May 2018 19:16:11 +0000
Message-ID: <41219.c392907198@nixpkgs.nixlore.dev>
In-Reply-To: <41219@nixpkgs.nixlore.dev>
References: <41219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41219#issuecomment-392907198
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41219&attempt_id=bcf46168-9948-4b2a-8fb0-9958f3beb768)

The following builds were skipped because they don't evaluate on aarch64-linux: racket

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
