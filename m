From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] distrho: unstable-2018-01-01 -> 2018-04-16
Date: Fri, 24 Aug 2018 00:23:10 +0000
Message-ID: <45522.c415613034@nixpkgs.nixlore.dev>
In-Reply-To: <45522@nixpkgs.nixlore.dev>
References: <45522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45522#issuecomment-415613034
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45522&attempt_id=dd41d1d0-350c-4442-9190-e9aab3411d46)

The following builds were skipped because they don't evaluate on aarch64-linux: distrho

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
