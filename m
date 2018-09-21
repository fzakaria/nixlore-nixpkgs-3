From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] afflib: 3.7.16 -> 3.7.17
Date: Fri, 21 Sep 2018 01:07:59 +0000
Message-ID: <47090.c423381730@nixpkgs.nixlore.dev>
In-Reply-To: <47090@nixpkgs.nixlore.dev>
References: <47090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47090#issuecomment-423381730
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47090&attempt_id=7960ef09-8119-4ec2-8df6-5f7011a9b2cf)

The following builds were skipped because they don't evaluate on x86_64-darwin: afflib

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
