From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] distrho: unstable-2018-01-01 -> 2018-04-16
Date: Thu, 23 Aug 2018 23:15:58 +0000
Message-ID: <45522.c415602638@nixpkgs.nixlore.dev>
In-Reply-To: <45522@nixpkgs.nixlore.dev>
References: <45522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45522#issuecomment-415602638
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45522&attempt_id=84ed0dd0-8adc-42d2-89c1-7b831d618f6c)

The following builds were skipped because they don't evaluate on x86_64-darwin: distrho

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
