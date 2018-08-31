From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curaengine: patch for compatibility with cmake 3.12
Date: Fri, 31 Aug 2018 14:08:17 +0000
Message-ID: <45869.c417675707@nixpkgs.nixlore.dev>
In-Reply-To: <45869@nixpkgs.nixlore.dev>
References: <45869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45869#issuecomment-417675707
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45869&attempt_id=2c3bdacf-250e-41ee-8c8a-16801b4c5b49)

The following builds were skipped because they don't evaluate on x86_64-darwin: curaengine

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
