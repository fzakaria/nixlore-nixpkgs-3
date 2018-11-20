From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alsaLib: 1.1.6 -> 1.1.7
Date: Tue, 20 Nov 2018 01:52:14 +0000
Message-ID: <50813.c440107624@nixpkgs.nixlore.dev>
In-Reply-To: <50813@nixpkgs.nixlore.dev>
References: <50813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50813#issuecomment-440107624
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50813&attempt_id=eef33431-914b-4e9c-959d-a3d445132666)

The following builds were skipped because they don't evaluate on x86_64-darwin: alsaLib

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
