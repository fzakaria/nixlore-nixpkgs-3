From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compton{,-git}: bump to v2, set COMPTON_VERSION so '--version' has sane output
Date: Sat, 15 Sep 2018 10:40:36 +0000
Message-ID: <46685.c421550935@nixpkgs.nixlore.dev>
In-Reply-To: <46685@nixpkgs.nixlore.dev>
References: <46685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46685#issuecomment-421550935
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46685&attempt_id=7c9d0a50-f94f-404d-9f38-20ea622cfedc)

The following builds were skipped because they don't evaluate on x86_64-darwin: compton, compton-git

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
