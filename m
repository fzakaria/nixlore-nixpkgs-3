From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multimon-ng: 1.1.5 -> 1.1.6
Date: Fri, 09 Nov 2018 18:17:47 +0000
Message-ID: <50046.c437448023@nixpkgs.nixlore.dev>
In-Reply-To: <50046@nixpkgs.nixlore.dev>
References: <50046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50046#issuecomment-437448023
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50046&attempt_id=b73e32f4-1516-4b55-aeb9-ee9c14c4d7bf)

The following builds were skipped because they don't evaluate on x86_64-darwin: multimon-ng

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
