From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatpak: 1.0.2 -> 1.0.4
Date: Tue, 16 Oct 2018 06:19:30 +0000
Message-ID: <48522.c430114844@nixpkgs.nixlore.dev>
In-Reply-To: <48522@nixpkgs.nixlore.dev>
References: <48522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48522#issuecomment-430114844
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48522&attempt_id=2895e998-ef90-451f-8cda-3ccf976ecd7a)

The following builds were skipped because they don't evaluate on x86_64-darwin: flatpak

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
