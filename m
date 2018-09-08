From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add more deepin packages
Date: Sat, 08 Sep 2018 16:12:57 +0000
Message-ID: <46373.c419654512@nixpkgs.nixlore.dev>
In-Reply-To: <46373@nixpkgs.nixlore.dev>
References: <46373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46373#issuecomment-419654512
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46373&attempt_id=85090b8c-0867-4608-aa18-e65c7a9203f1)

The following builds were skipped because they don't evaluate on x86_64-darwin: deepin.deepin-sound-theme, deepin.go-gir-generator, deepin.go-lib, deepin.go-dbus-generator, deepin.go-dbus-factory, deepin.dbus-factory

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
