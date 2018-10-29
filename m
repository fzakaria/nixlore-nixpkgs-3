From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steam: refactor steam-runtime
Date: Mon, 29 Oct 2018 19:30:34 +0000
Message-ID: <49420.c434047792@nixpkgs.nixlore.dev>
In-Reply-To: <49420@nixpkgs.nixlore.dev>
References: <49420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49420#issuecomment-434047792
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49420&attempt_id=0e265d12-7264-4b9f-a900-b00d083c373c)

The following builds were skipped because they don't evaluate on x86_64-linux: steam

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
