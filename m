From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pasystray: 0.6.0 -> 0.7.0
Date: Mon, 01 Oct 2018 19:41:36 +0000
Message-ID: <47618.c426036777@nixpkgs.nixlore.dev>
In-Reply-To: <47618@nixpkgs.nixlore.dev>
References: <47618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47618#issuecomment-426036777
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47618&attempt_id=eef7bbe2-b9c8-4d37-bc8a-d533e930b672)

The following builds were skipped because they don't evaluate on x86_64-darwin: pasystray

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
