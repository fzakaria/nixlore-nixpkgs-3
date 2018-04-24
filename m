From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osrm-backend: 5.16.4 -> 5.17.2
Date: Tue, 24 Apr 2018 17:33:16 +0000
Message-ID: <39411.c384016536@nixpkgs.nixlore.dev>
In-Reply-To: <39411@nixpkgs.nixlore.dev>
References: <39411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39411#issuecomment-384016536
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39411&attempt_id=88dcc711-c3a7-4a81-9b70-31140c27ec0a)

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
