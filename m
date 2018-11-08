From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] theft: 0.4.3 -> 0.4.4
Date: Thu, 08 Nov 2018 20:00:19 +0000
Message-ID: <49935.c437135909@nixpkgs.nixlore.dev>
In-Reply-To: <49935@nixpkgs.nixlore.dev>
References: <49935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49935#issuecomment-437135909
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49935&attempt_id=ba62c0a8-211e-448a-83be-86d0611c55c7)

The following builds were skipped because they don't evaluate on x86_64-darwin: theft

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
