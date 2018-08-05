From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logrotate: make mailutils overridable
Date: Sun, 05 Aug 2018 19:28:02 +0000
Message-ID: <44504.c410542093@nixpkgs.nixlore.dev>
In-Reply-To: <44504@nixpkgs.nixlore.dev>
References: <44504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44504#issuecomment-410542093
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44504&attempt_id=ecf09d80-d8f2-4cb5-b841-eb429fc925e6)

The following builds were skipped because they don't evaluate on x86_64-darwin: logrotate

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
