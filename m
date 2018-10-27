From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkvtoolnix: 27.0.0 -> 28.2.0
Date: Sat, 27 Oct 2018 13:01:45 +0000
Message-ID: <49253.c433618374@nixpkgs.nixlore.dev>
In-Reply-To: <49253@nixpkgs.nixlore.dev>
References: <49253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49253#issuecomment-433618374
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49253&attempt_id=a1323e9a-4203-4421-b9f7-dae1dfbd0240)

The following builds were skipped because they don't evaluate on x86_64-darwin: mkvtoolnix

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
