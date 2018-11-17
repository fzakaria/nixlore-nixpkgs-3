From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stress-ng: 0.06.14 -> 0.09.46
Date: Sat, 17 Nov 2018 15:54:54 +0000
Message-ID: <50506.c439627039@nixpkgs.nixlore.dev>
In-Reply-To: <50506@nixpkgs.nixlore.dev>
References: <50506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50506#issuecomment-439627039
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50506&attempt_id=7822c81d-e7e0-4203-965f-a05216b2b669)

The following builds were skipped because they don't evaluate on x86_64-darwin: stress-ng

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
