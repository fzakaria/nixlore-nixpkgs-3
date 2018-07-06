From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [backport 18.03] gocryptfs: 1.1.1 -> 1.5
Date: Fri, 06 Jul 2018 16:59:01 +0000
Message-ID: <43124.c403090963@nixpkgs.nixlore.dev>
In-Reply-To: <43124@nixpkgs.nixlore.dev>
References: <43124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43124#issuecomment-403090963
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43124&attempt_id=878a6e53-d063-4f6c-b664-abd5cca92350)

The following builds were skipped because they don't evaluate on aarch64-linux: gocryptfs

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
