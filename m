From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xsecurelock: git-2018-07-10 -> 1.0
Date: Mon, 13 Aug 2018 23:02:09 +0000
Message-ID: <44998.c412694484@nixpkgs.nixlore.dev>
In-Reply-To: <44998@nixpkgs.nixlore.dev>
References: <44998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44998#issuecomment-412694484
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44998&attempt_id=85a1e92e-6bc7-4ec5-b5ce-0661a7ce4671)

The following builds were skipped because they don't evaluate on x86_64-darwin: xsecurelock

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
