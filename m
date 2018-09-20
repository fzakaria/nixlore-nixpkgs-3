From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mixxx: 2.1.3 -> 2.1.4
Date: Thu, 20 Sep 2018 17:05:28 +0000
Message-ID: <47012.c423259797@nixpkgs.nixlore.dev>
In-Reply-To: <47012@nixpkgs.nixlore.dev>
References: <47012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47012#issuecomment-423259797
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47012&attempt_id=f594df43-609a-472a-afec-4ca779d6dcdb)

The following builds were skipped because they don't evaluate on x86_64-darwin: mixxx

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
