From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-file-transfer: 3.5 -> 3.6
Date: Sat, 10 Nov 2018 10:56:57 +0000
Message-ID: <50158.c437575632@nixpkgs.nixlore.dev>
In-Reply-To: <50158@nixpkgs.nixlore.dev>
References: <50158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50158#issuecomment-437575632
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50158&attempt_id=dab673dd-601f-4f12-8eb7-daa907f5891e)

The following builds were skipped because they don't evaluate on x86_64-darwin: android-file-transfer

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
