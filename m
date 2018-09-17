From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.mahotas: skip `test_moments.test_normalize` testcase
Date: Mon, 17 Sep 2018 18:05:22 +0000
Message-ID: <46793.c422114070@nixpkgs.nixlore.dev>
In-Reply-To: <46793@nixpkgs.nixlore.dev>
References: <46793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46793#issuecomment-422114070
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46793&attempt_id=a0ecc457-1d22-492e-b66b-23b646439125)

The following builds were skipped because they don't evaluate on x86_64-darwin: python27Packages.mahotas, python36Packages.mahotas

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
