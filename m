From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulseaudio-modules-bt: init at unstable-2018-09-11
Date: Tue, 11 Sep 2018 02:28:10 +0000
Message-ID: <46505.c420125335@nixpkgs.nixlore.dev>
In-Reply-To: <46505@nixpkgs.nixlore.dev>
References: <46505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46505#issuecomment-420125335
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46505&attempt_id=afb15885-4d02-40b4-ac3f-528297b9457d)

The following builds were skipped because they don't evaluate on x86_64-darwin: pulseaudio-modules-bt

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
