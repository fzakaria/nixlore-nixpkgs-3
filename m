From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update bcachefs
Date: Wed, 17 Oct 2018 01:22:38 +0000
Message-ID: <48598.c430456167@nixpkgs.nixlore.dev>
In-Reply-To: <48598@nixpkgs.nixlore.dev>
References: <48598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48598#issuecomment-430456167
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48598&attempt_id=854ec8f6-8eba-4520-a089-5b2763b7371d)

The following builds were skipped because they don't evaluate on x86_64-darwin: linux_testing_bcachefs, bcachefs-tools

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
