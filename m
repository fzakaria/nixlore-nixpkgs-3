From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] archivemount: 0.8.9 -> 0.8.12
Date: Sun, 01 Apr 2018 01:26:16 +0000
Message-ID: <38276.c377735681@nixpkgs.nixlore.dev>
In-Reply-To: <38276@nixpkgs.nixlore.dev>
References: <38276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38276#issuecomment-377735681
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38276&attempt_id=3db1012c-5e79-43c5-9d4a-db925602743a)

The following builds were skipped because they don't evaluate on x86_64-darwin: archivemount

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
