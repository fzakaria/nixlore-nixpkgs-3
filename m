From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnustep.back: 0.25.0 -> 0.26.2
Date: Tue, 20 Mar 2018 09:52:45 +0000
Message-ID: <37425.c374537283@nixpkgs.nixlore.dev>
In-Reply-To: <37425@nixpkgs.nixlore.dev>
References: <37425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37425#issuecomment-374537283
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37425&attempt_id=88734bb2-c10e-434b-b768-179dc3a9334c)

The following builds were skipped because they don't evaluate on x86_64-darwin: gnustep.back

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
