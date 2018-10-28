From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mono46: mark as insecure (CVE-2018-1002208)
Date: Sun, 28 Oct 2018 21:58:25 +0000
Message-ID: <49369.c433745308@nixpkgs.nixlore.dev>
In-Reply-To: <49369@nixpkgs.nixlore.dev>
References: <49369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49369#issuecomment-433745308
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49369&attempt_id=f610412d-da7d-456d-ae1d-97e5dff04611)

The following builds were skipped because they don't evaluate on aarch64-linux: mono46

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
