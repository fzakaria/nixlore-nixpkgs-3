From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] molden: 5.7 -> 5.8.2
Date: Sat, 18 Aug 2018 16:58:21 +0000
Message-ID: <45303.c414071833@nixpkgs.nixlore.dev>
In-Reply-To: <45303@nixpkgs.nixlore.dev>
References: <45303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45303#issuecomment-414071833
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45303&attempt_id=9159c371-1a71-4a38-b966-7ad0eb99b647)

The following builds were skipped because they don't evaluate on x86_64-darwin: molden

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
