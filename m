From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ponyc: 0.24.2 -> 0.24.4
Date: Tue, 31 Jul 2018 09:47:49 +0000
Message-ID: <44258.c409162597@nixpkgs.nixlore.dev>
In-Reply-To: <44258@nixpkgs.nixlore.dev>
References: <44258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44258#issuecomment-409162597
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44258&attempt_id=16da1a90-a2c0-47a6-9ec5-c4724f65eac2)

The following builds were skipped because they don't evaluate on aarch64-linux: ponyc, pony-stable

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
