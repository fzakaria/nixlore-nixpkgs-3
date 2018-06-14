From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forkstat: 0.02.02 -> 0.02.03
Date: Thu, 14 Jun 2018 15:07:48 +0000
Message-ID: <42016.c397329761@nixpkgs.nixlore.dev>
In-Reply-To: <42016@nixpkgs.nixlore.dev>
References: <42016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42016#issuecomment-397329761
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42016&attempt_id=79cf446c-1a54-464a-87b4-62384583734f)

The following builds were skipped because they don't evaluate on x86_64-darwin: forkstat

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
