From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] checkstyle: 8.12 -> 8.13
Date: Tue, 16 Oct 2018 06:35:43 +0000
Message-ID: <48524.c430118093@nixpkgs.nixlore.dev>
In-Reply-To: <48524@nixpkgs.nixlore.dev>
References: <48524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48524#issuecomment-430118093
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48524&attempt_id=6f12fdcb-5699-4a55-85ae-6060d4e6b101)

The following builds were skipped because they don't evaluate on x86_64-darwin: checkstyle

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
