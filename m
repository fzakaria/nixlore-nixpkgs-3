From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chrony: 3.2 -> 3.3
Date: Wed, 11 Apr 2018 07:59:15 +0000
Message-ID: <38735.c380363216@nixpkgs.nixlore.dev>
In-Reply-To: <38735@nixpkgs.nixlore.dev>
References: <38735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38735#issuecomment-380363216
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38735&attempt_id=cd091c99-234c-49ea-af45-9bd43e833ba9)

The following builds were skipped because they don't evaluate on x86_64-darwin: chrony

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
