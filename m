From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libglvnd: patch from upstream for libdl
Date: Sat, 31 Mar 2018 04:46:10 +0000
Message-ID: <38170.c377665833@nixpkgs.nixlore.dev>
In-Reply-To: <38170@nixpkgs.nixlore.dev>
References: <38170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38170#issuecomment-377665833
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38170&attempt_id=a0b363ff-28bc-4f00-a77f-73db480932a5)

The following builds were skipped because they don't evaluate on x86_64-darwin: libglvnd

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
