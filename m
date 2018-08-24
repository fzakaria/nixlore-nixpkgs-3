From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udisks: 2.7.7 -> 2.8.0
Date: Fri, 24 Aug 2018 02:25:48 +0000
Message-ID: <45533.c415631641@nixpkgs.nixlore.dev>
In-Reply-To: <45533@nixpkgs.nixlore.dev>
References: <45533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45533#issuecomment-415631641
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45533&attempt_id=e8f94ffd-7989-42e5-9010-6f482a08ea7b)

The following builds were skipped because they don't evaluate on x86_64-darwin: udisks

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
