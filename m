From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwupd: 1.1.1 -> 1.1.2
Date: Thu, 20 Sep 2018 21:13:36 +0000
Message-ID: <47057.c423335370@nixpkgs.nixlore.dev>
In-Reply-To: <47057@nixpkgs.nixlore.dev>
References: <47057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47057#issuecomment-423335370
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47057&attempt_id=3186df1e-a9f7-480f-b68e-b940c4e2b19b)

The following builds were skipped because they don't evaluate on x86_64-darwin: fwupd

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
