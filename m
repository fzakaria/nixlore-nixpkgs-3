From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] criu: 3.8.1 -> 3.9
Date: Wed, 23 May 2018 08:07:20 +0000
Message-ID: <40975.c391258719@nixpkgs.nixlore.dev>
In-Reply-To: <40975@nixpkgs.nixlore.dev>
References: <40975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40975#issuecomment-391258719
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40975&attempt_id=de224eb4-954c-4093-87d7-35ef39f3f3e8)

The following builds were skipped because they don't evaluate on x86_64-darwin: criu

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
