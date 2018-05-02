From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ltrace: fix warnings and bugs using patches from debian
Date: Wed, 02 May 2018 19:00:01 +0000
Message-ID: <39877.c386085039@nixpkgs.nixlore.dev>
In-Reply-To: <39877@nixpkgs.nixlore.dev>
References: <39877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39877#issuecomment-386085039
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39877&attempt_id=ecbdaa5a-8fa5-4b1b-af8a-911b6087e5e0)

The following builds were skipped because they don't evaluate on x86_64-darwin: ltrace

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
