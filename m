From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asunder: 2.9.2 -> 2.9.3
Date: Wed, 11 Apr 2018 10:25:41 +0000
Message-ID: <38750.c380404162@nixpkgs.nixlore.dev>
In-Reply-To: <38750@nixpkgs.nixlore.dev>
References: <38750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38750#issuecomment-380404162
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38750&attempt_id=f1d433d5-198e-4349-8ec1-564a6ccb141e)

The following builds were skipped because they don't evaluate on x86_64-darwin: asunder

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
