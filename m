From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hstr: 1.24 -> 1.25
Date: Fri, 11 May 2018 14:17:27 +0000
Message-ID: <40352.c388377117@nixpkgs.nixlore.dev>
In-Reply-To: <40352@nixpkgs.nixlore.dev>
References: <40352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40352#issuecomment-388377117
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40352&attempt_id=3df46165-06d4-4f30-8666-67c1acd3950e)

The following builds were skipped because they don't evaluate on x86_64-darwin: hstr

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
