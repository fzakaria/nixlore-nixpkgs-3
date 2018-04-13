From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mergerfs: 2.24.0 -> 2.24.2
Date: Fri, 13 Apr 2018 09:56:03 +0000
Message-ID: <38895.c381086916@nixpkgs.nixlore.dev>
In-Reply-To: <38895@nixpkgs.nixlore.dev>
References: <38895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38895#issuecomment-381086916
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38895&attempt_id=141f9531-9543-4163-a763-ed75e7462e36)

The following builds were skipped because they don't evaluate on x86_64-darwin: mergerfs

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
