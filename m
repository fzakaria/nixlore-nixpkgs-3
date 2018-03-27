From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Backport: opal: build with gcc6
Date: Tue, 27 Mar 2018 21:50:57 +0000
Message-ID: <37942.c376687708@nixpkgs.nixlore.dev>
In-Reply-To: <37942@nixpkgs.nixlore.dev>
References: <37942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37942#issuecomment-376687708
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37942&attempt_id=c8d10877-df10-45ca-a755-caaacd58fccc)

The following builds were skipped because they don't evaluate on x86_64-darwin: opal

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
