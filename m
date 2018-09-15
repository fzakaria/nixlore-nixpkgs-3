From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libx86emu: 2.0 -> 2.1
Date: Sat, 15 Sep 2018 00:10:02 +0000
Message-ID: <46624.c421514592@nixpkgs.nixlore.dev>
In-Reply-To: <46624@nixpkgs.nixlore.dev>
References: <46624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46624#issuecomment-421514592
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46624&attempt_id=1cd895a8-a4d4-49db-8700-3def9f468d1a)

The following builds were skipped because they don't evaluate on x86_64-darwin: libx86emu, hwinfo

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
