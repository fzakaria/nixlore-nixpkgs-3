From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] insomnia: 5.16.0 -> 5.16.1
Date: Wed, 02 May 2018 22:20:44 +0000
Message-ID: <39890.c386139473@nixpkgs.nixlore.dev>
In-Reply-To: <39890@nixpkgs.nixlore.dev>
References: <39890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39890#issuecomment-386139473
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39890&attempt_id=dac41f52-2f34-4aaf-b4f4-3ef6c975984f)

The following builds were skipped because they don't evaluate on x86_64-darwin: insomnia

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
