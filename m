From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libosinfo: 1.1.0 -> 1.2.0
Date: Thu, 20 Sep 2018 19:34:46 +0000
Message-ID: <47041.c423306097@nixpkgs.nixlore.dev>
In-Reply-To: <47041@nixpkgs.nixlore.dev>
References: <47041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47041#issuecomment-423306097
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47041&attempt_id=123bdd82-c90d-4746-81e7-b3c5d594fccb)

The following builds were skipped because they don't evaluate on x86_64-darwin: libosinfo

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
