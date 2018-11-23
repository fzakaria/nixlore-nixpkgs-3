From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runc: 1.0.0-rc5 -> 1.0.0-rc6
Date: Fri, 23 Nov 2018 11:06:42 +0000
Message-ID: <50942.c441213188@nixpkgs.nixlore.dev>
In-Reply-To: <50942@nixpkgs.nixlore.dev>
References: <50942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50942#issuecomment-441213188
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50942&attempt_id=e635dc0c-98b4-450e-839c-9d0b8daf8d68)

The following builds were skipped because they don't evaluate on x86_64-darwin: runc

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
