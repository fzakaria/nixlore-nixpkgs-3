From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eternal-terminal: 4.1.2 -> 5.1.0
Date: Fri, 31 Aug 2018 01:30:42 +0000
Message-ID: <45834.c417520695@nixpkgs.nixlore.dev>
In-Reply-To: <45834@nixpkgs.nixlore.dev>
References: <45834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45834#issuecomment-417520695
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45834&attempt_id=dda58e32-07ac-41f3-904a-871d6e6b2459)

The following builds were skipped because they don't evaluate on x86_64-darwin: eternal-terminal

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
