From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kile: 2017-02-09 -> 2.9.92
Date: Wed, 24 Oct 2018 19:21:30 +0000
Message-ID: <49073.c432794508@nixpkgs.nixlore.dev>
In-Reply-To: <49073@nixpkgs.nixlore.dev>
References: <49073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49073#issuecomment-432794508
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49073&attempt_id=e711ff2e-8899-42ca-a69d-8faa5883bf16)

The following builds were skipped because they don't evaluate on x86_64-darwin: kile

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
