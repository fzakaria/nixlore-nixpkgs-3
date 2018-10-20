From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [18.03] Security backport for fuse (CVE-2018-10906)
Date: Sat, 20 Oct 2018 19:00:06 +0000
Message-ID: <48757.c431609146@nixpkgs.nixlore.dev>
In-Reply-To: <48757@nixpkgs.nixlore.dev>
References: <48757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48757#issuecomment-431609146
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48757&attempt_id=aa175193-fa10-4ee5-a5a5-c215f3846103)

The following builds were skipped because they don't evaluate on x86_64-darwin: fuse, fuse3

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
