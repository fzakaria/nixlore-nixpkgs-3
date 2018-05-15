From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] thin-provisioning-tools: 0.7.5 -> 0.7.6, fix w/musl, enable parallel
Date: Tue, 15 May 2018 21:21:57 +0000
Message-ID: <40559.c389317650@nixpkgs.nixlore.dev>
In-Reply-To: <40559@nixpkgs.nixlore.dev>
References: <40559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40559#issuecomment-389317650
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40559&attempt_id=5b1587c0-66b9-4222-be5f-d8eeadedf40c)

The following builds were skipped because they don't evaluate on x86_64-darwin: thin-provisioning-tools

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
