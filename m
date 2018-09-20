From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leatherman: 1.4.2 -> 1.5.0
Date: Thu, 20 Sep 2018 19:09:28 +0000
Message-ID: <47035.c423298733@nixpkgs.nixlore.dev>
In-Reply-To: <47035@nixpkgs.nixlore.dev>
References: <47035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47035#issuecomment-423298733
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47035&attempt_id=04c7ad16-6507-4d96-b3c3-82b843e4c5c1)

The following builds were skipped because they don't evaluate on x86_64-darwin: leatherman

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
