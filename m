From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pwndbg: init at 2018-04-06
Date: Fri, 06 Apr 2018 07:38:17 +0000
Message-ID: <38502.c379173764@nixpkgs.nixlore.dev>
In-Reply-To: <38502@nixpkgs.nixlore.dev>
References: <38502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38502#issuecomment-379173764
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38502&attempt_id=e8ef3420-3dc3-4dc5-9534-f4ebdf34d35c)

The following builds were skipped because they don't evaluate on x86_64-darwin: pwndbg

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
