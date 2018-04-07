From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iasl: 20170303 -> 20180313
Date: Sat, 07 Apr 2018 16:41:54 +0000
Message-ID: <38557.c379482784@nixpkgs.nixlore.dev>
In-Reply-To: <38557@nixpkgs.nixlore.dev>
References: <38557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38557#issuecomment-379482784
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38557&attempt_id=03d1acd9-af52-4299-b24b-563a6b3a5a02)

The following builds were skipped because they don't evaluate on x86_64-darwin: iasl

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
