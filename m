From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpxsee: 6.2 -> 6.3
Date: Sat, 10 Nov 2018 03:34:32 +0000
Message-ID: <50111.c437555107@nixpkgs.nixlore.dev>
In-Reply-To: <50111@nixpkgs.nixlore.dev>
References: <50111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50111#issuecomment-437555107
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50111&attempt_id=06cc2b19-2b8c-4dfc-bef8-04e411dc655d)

The following builds were skipped because they don't evaluate on x86_64-darwin: gpxsee

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
