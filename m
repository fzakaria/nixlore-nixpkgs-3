From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfsprogs: replace glibc-2.27 patch w/upstream variant
Date: Mon, 26 Mar 2018 20:05:24 +0000
Message-ID: <37888.c376294129@nixpkgs.nixlore.dev>
In-Reply-To: <37888@nixpkgs.nixlore.dev>
References: <37888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37888#issuecomment-376294129
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37888&attempt_id=c2dcc7f2-4fb6-49cf-8146-dd186f6fa8de)

The following builds were skipped because they don't evaluate on x86_64-darwin: xfsprogs

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
