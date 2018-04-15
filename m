From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iputils: enable rarpd
Date: Sun, 15 Apr 2018 08:48:56 +0000
Message-ID: <38956.c381390556@nixpkgs.nixlore.dev>
In-Reply-To: <38956@nixpkgs.nixlore.dev>
References: <38956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38956#issuecomment-381390556
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38956&attempt_id=0813b206-d59f-4265-9311-8c30e085365c)

The following builds were skipped because they don't evaluate on x86_64-darwin: iputils

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
