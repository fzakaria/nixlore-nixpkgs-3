From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ecl: Use boehmgc
Date: Mon, 23 Apr 2018 23:14:48 +0000
Message-ID: <39391.c383751800@nixpkgs.nixlore.dev>
In-Reply-To: <39391@nixpkgs.nixlore.dev>
References: <39391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39391#issuecomment-383751800
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39391&attempt_id=e0990824-0cce-48ca-86e7-c428f1cb780e)

The following builds were skipped because they don't evaluate on x86_64-darwin: maxima-ecl

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
