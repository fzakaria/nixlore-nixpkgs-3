From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] purple-discord: init at 2018-04-10
Date: Wed, 11 Apr 2018 00:11:20 +0000
Message-ID: <38686.c380286009@nixpkgs.nixlore.dev>
In-Reply-To: <38686@nixpkgs.nixlore.dev>
References: <38686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38686#issuecomment-380286009
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38686&attempt_id=8329f85b-f607-4896-b50c-9a576733afe6)

The following builds were skipped because they don't evaluate on x86_64-darwin: pidgin-discord

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
