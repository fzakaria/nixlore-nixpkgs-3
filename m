From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pahole: (??) -> v1.12, cleanup
Date: Wed, 19 Sep 2018 19:58:09 +0000
Message-ID: <46913.c422937785@nixpkgs.nixlore.dev>
In-Reply-To: <46913@nixpkgs.nixlore.dev>
References: <46913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46913#issuecomment-422937785
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46913&attempt_id=0d834a2e-bf69-4556-8c32-9c97da7409e7)

The following builds were skipped because they don't evaluate on x86_64-darwin: pahole

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
