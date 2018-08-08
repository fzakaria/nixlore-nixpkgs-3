From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qsynth: 0.5.1 -> 0.5.2
Date: Wed, 08 Aug 2018 10:15:32 +0000
Message-ID: <44701.c411357454@nixpkgs.nixlore.dev>
In-Reply-To: <44701@nixpkgs.nixlore.dev>
References: <44701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44701#issuecomment-411357454
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44701&attempt_id=fe35559c-f514-4818-904d-3df2403e3e95)

The following builds were skipped because they don't evaluate on x86_64-darwin: qsynth

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
