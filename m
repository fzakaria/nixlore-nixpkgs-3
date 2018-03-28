From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firmwareLinuxNonfree: 2018-01-04 -> 2018-03-20
Date: Wed, 28 Mar 2018 00:29:13 +0000
Message-ID: <37930.c376719298@nixpkgs.nixlore.dev>
In-Reply-To: <37930@nixpkgs.nixlore.dev>
References: <37930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37930#issuecomment-376719298
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37930&attempt_id=a12f900d-2127-4e38-ac53-45141fcb4973)

The following builds were skipped because they don't evaluate on x86_64-darwin: firmwareLinuxNonfree

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
