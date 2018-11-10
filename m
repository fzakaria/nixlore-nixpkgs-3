From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eid-mw: 4.4.8 -> 4.4.9
Date: Sat, 10 Nov 2018 04:56:53 +0000
Message-ID: <50123.c437558531@nixpkgs.nixlore.dev>
In-Reply-To: <50123@nixpkgs.nixlore.dev>
References: <50123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50123#issuecomment-437558531
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50123&attempt_id=b623d31d-8b5c-416d-aaf1-8ac1b4f1a614)

The following builds were skipped because they don't evaluate on x86_64-darwin: eid-mw

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
