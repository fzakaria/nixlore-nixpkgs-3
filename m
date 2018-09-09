From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xsettingsd: git-2015-06-14 -> 1.0.0
Date: Sun, 09 Sep 2018 13:11:12 +0000
Message-ID: <46420.c419715050@nixpkgs.nixlore.dev>
In-Reply-To: <46420@nixpkgs.nixlore.dev>
References: <46420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46420#issuecomment-419715050
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46420&attempt_id=69b7dc9d-dc69-4875-811e-3562fa4cdef4)

The following builds were skipped because they don't evaluate on x86_64-darwin: xsettingsd

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
