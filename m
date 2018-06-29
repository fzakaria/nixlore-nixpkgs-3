From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Enable parallel building for rtaudio and rtmidi
Date: Fri, 29 Jun 2018 23:09:31 +0000
Message-ID: <42678.c401495408@nixpkgs.nixlore.dev>
In-Reply-To: <42678@nixpkgs.nixlore.dev>
References: <42678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42678#issuecomment-401495408
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42678&attempt_id=8463d134-0198-40dc-a041-79cb2e2c872b)

The following builds were skipped because they don't evaluate on x86_64-darwin: rtaudio, rtmidi, i-score

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
