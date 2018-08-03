From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pius: introduce perl as buildInput
Date: Fri, 03 Aug 2018 17:06:27 +0000
Message-ID: <44415.c410316794@nixpkgs.nixlore.dev>
In-Reply-To: <44415@nixpkgs.nixlore.dev>
References: <44415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44415#issuecomment-410316794
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44415&attempt_id=6eb865c6-d2f0-40a5-9adc-ff7a53ed593c)

The following builds were skipped because they don't evaluate on x86_64-darwin: pius

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
