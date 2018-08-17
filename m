From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntp: 4.2.8p11 -> 4.2.8p12
Date: Fri, 17 Aug 2018 04:13:17 +0000
Message-ID: <45180.c413752561@nixpkgs.nixlore.dev>
In-Reply-To: <45180@nixpkgs.nixlore.dev>
References: <45180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45180#issuecomment-413752561
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45180&attempt_id=18bb2af7-ebf3-49e6-b171-fee9eec59158)

The following builds were skipped because they don't evaluate on x86_64-darwin: ntp

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
