From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] racket: 6.12 -> 7.0
Date: Sun, 26 Aug 2018 12:55:10 +0000
Message-ID: <45650.c416037039@nixpkgs.nixlore.dev>
In-Reply-To: <45650@nixpkgs.nixlore.dev>
References: <45650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45650#issuecomment-416037039
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45650&attempt_id=0289f251-d086-42f1-993b-0256b7e3628e)

The following builds were skipped because they don't evaluate on x86_64-darwin: racket

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
