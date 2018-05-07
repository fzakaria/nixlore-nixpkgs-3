From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: liblgvnd fix for libGL.so in libpath
Date: Mon, 07 May 2018 23:49:21 +0000
Message-ID: <40150.c387240695@nixpkgs.nixlore.dev>
In-Reply-To: <40150@nixpkgs.nixlore.dev>
References: <40150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40150#issuecomment-387240695
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40150&attempt_id=42079924-5a7d-4586-9508-312c091be334)

The following builds were skipped because they don't evaluate on x86_64-darwin: zoom-us

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
