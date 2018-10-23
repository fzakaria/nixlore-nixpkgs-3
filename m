From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysstat: 12.0.1 -> 12.1.1
Date: Tue, 23 Oct 2018 15:06:29 +0000
Message-ID: <48886.c432286072@nixpkgs.nixlore.dev>
In-Reply-To: <48886@nixpkgs.nixlore.dev>
References: <48886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48886#issuecomment-432286072
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48886&attempt_id=5e0ca8e3-9b26-414d-bed1-eae4b9fe53f9)

The following builds were skipped because they don't evaluate on x86_64-darwin: sysstat

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
