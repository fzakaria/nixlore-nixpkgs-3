From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbittorrent: 4.1.3 -> 4.1.4
Date: Thu, 29 Nov 2018 19:34:43 +0000
Message-ID: <51242.c442964271@nixpkgs.nixlore.dev>
In-Reply-To: <51242@nixpkgs.nixlore.dev>
References: <51242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51242#issuecomment-442964271
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51242&attempt_id=5de07016-e087-4091-b733-03b8649a62a4)

The following builds were skipped because they don't evaluate on x86_64-darwin: qbittorrent

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
