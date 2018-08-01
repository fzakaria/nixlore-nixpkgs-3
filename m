From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Android Studio improvements
Date: Wed, 01 Aug 2018 18:06:54 +0000
Message-ID: <44310.c409668112@nixpkgs.nixlore.dev>
In-Reply-To: <44310@nixpkgs.nixlore.dev>
References: <44310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44310#issuecomment-409668112
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44310&attempt_id=eff2ec8a-326c-42d0-92ac-ef91d962c3a6)

The following builds were skipped because they don't evaluate on x86_64-darwin: android-studio-preview

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
