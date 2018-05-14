From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osrm-backend: 5.17.2 -> 5.18.0
Date: Mon, 14 May 2018 06:19:18 +0000
Message-ID: <40472.c388708621@nixpkgs.nixlore.dev>
In-Reply-To: <40472@nixpkgs.nixlore.dev>
References: <40472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40472#issuecomment-388708621
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40472&attempt_id=dcb621e9-e7a4-48a9-8e81-817bf4b4325b)

The following builds were skipped because they don't evaluate on x86_64-darwin: osrm-backend

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
