From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] musl: pick upstream fixes and improvements
Date: Tue, 25 Sep 2018 05:16:55 +0000
Message-ID: <47308.c424209978@nixpkgs.nixlore.dev>
In-Reply-To: <47308@nixpkgs.nixlore.dev>
References: <47308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47308#issuecomment-424209978
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47308&attempt_id=167458c1-3c83-4652-a634-912ae3176be9)

The following builds were skipped because they don't evaluate on x86_64-darwin: musl

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
