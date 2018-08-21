From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mono5.x: mark mono >= 5 broken on aarch64
Date: Tue, 21 Aug 2018 18:59:18 +0000
Message-ID: <45436.c414785316@nixpkgs.nixlore.dev>
In-Reply-To: <45436@nixpkgs.nixlore.dev>
References: <45436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45436#issuecomment-414785316
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45436&attempt_id=46cd9f47-bed9-4f7c-8ba4-f45be754187c)

The following builds were skipped because they don't evaluate on aarch64-linux: mono5

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
