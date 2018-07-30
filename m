From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_pulseaudio:_11.1_=E2=86=92_12.2?=
Date: Mon, 30 Jul 2018 14:28:28 +0000
Message-ID: <43160.c408883073@nixpkgs.nixlore.dev>
In-Reply-To: <43160@nixpkgs.nixlore.dev>
References: <43160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43160#issuecomment-408883073
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43160&attempt_id=3fb3548a-b6a5-4d28-b49d-eb16ad01270d)

The following builds were skipped because they don't evaluate on x86_64-darwin: paprefs, pulseaudio

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
