From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jaaa: 0.8.4 -> 0.9.2
Date: Fri, 07 Sep 2018 02:13:45 +0000
Message-ID: <46261.c419298388@nixpkgs.nixlore.dev>
In-Reply-To: <46261@nixpkgs.nixlore.dev>
References: <46261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46261#issuecomment-419298388
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46261&attempt_id=dee7ddee-3bd6-4376-a951-d3063dc6f2fb)

The following builds were skipped because they don't evaluate on x86_64-darwin: jaaa

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
