From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mod_wsgi: 4.6.2 -> 4.6.3
Date: Sun, 01 Apr 2018 01:54:15 +0000
Message-ID: <38278.c377736872@nixpkgs.nixlore.dev>
In-Reply-To: <38278@nixpkgs.nixlore.dev>
References: <38278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38278#issuecomment-377736872
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38278&attempt_id=0253d1d3-9ceb-46fe-9890-084237e1d8f5)

The following builds were skipped because they don't evaluate on x86_64-darwin: mod_wsgi

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
