From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmr-stak: 2.4.7 -> 2.5.0
Date: Sun, 14 Oct 2018 00:13:44 +0000
Message-ID: <48346.c429585777@nixpkgs.nixlore.dev>
In-Reply-To: <48346@nixpkgs.nixlore.dev>
References: <48346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48346#issuecomment-429585777
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48346&attempt_id=7970c1ef-5351-4a07-85a2-b8fc32ef1227)

The following builds were skipped because they don't evaluate on x86_64-darwin: xmr-stak

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
