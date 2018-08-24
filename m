From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flightgear: 2017.3.1 -> 2018.2.2
Date: Fri, 24 Aug 2018 22:42:37 +0000
Message-ID: <45487.c415901149@nixpkgs.nixlore.dev>
In-Reply-To: <45487@nixpkgs.nixlore.dev>
References: <45487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45487#issuecomment-415901149
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45487&attempt_id=16edab02-f8ec-442c-905e-fbe19bf05a30)

The following builds were skipped because they don't evaluate on x86_64-darwin: simgear, flightgear

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
