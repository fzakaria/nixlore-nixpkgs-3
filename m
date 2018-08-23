From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] synthv1: 0.9.0 -> 0.9.2
Date: Thu, 23 Aug 2018 22:34:37 +0000
Message-ID: <45517.c415592530@nixpkgs.nixlore.dev>
In-Reply-To: <45517@nixpkgs.nixlore.dev>
References: <45517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45517#issuecomment-415592530
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45517&attempt_id=b0d5df2e-fa1b-4442-9cff-ec4552bf3490)

The following builds were skipped because they don't evaluate on x86_64-darwin: synthv1

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
