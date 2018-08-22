From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] numactl: 2.0.11 -> 2.0.12
Date: Wed, 22 Aug 2018 18:09:57 +0000
Message-ID: <45461.c415126668@nixpkgs.nixlore.dev>
In-Reply-To: <45461@nixpkgs.nixlore.dev>
References: <45461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45461#issuecomment-415126668
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45461&attempt_id=861dc82c-20e6-4a93-84c3-e82646448b42)

The following builds were skipped because they don't evaluate on x86_64-darwin: numactl

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
