From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssdeep: 2.13 -> 2.14.1
Date: Thu, 16 Aug 2018 19:44:15 +0000
Message-ID: <45114.c413662470@nixpkgs.nixlore.dev>
In-Reply-To: <45114@nixpkgs.nixlore.dev>
References: <45114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45114#issuecomment-413662470
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45114&attempt_id=c84cebe3-9a63-4d1e-b4c1-9b74a7e87c69)

The following builds were skipped because they don't evaluate on x86_64-linux: python27Packages.ssdeep, python36Packages.ssdeep

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
