From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brightnessctl: 0.3.2 -> 0.4
Date: Tue, 25 Sep 2018 15:25:56 +0000
Message-ID: <47336.c424389307@nixpkgs.nixlore.dev>
In-Reply-To: <47336@nixpkgs.nixlore.dev>
References: <47336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47336#issuecomment-424389307
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47336&attempt_id=2f1247ad-37e8-4df7-8d9f-36c5a50a5704)

The following builds were skipped because they don't evaluate on x86_64-darwin: brightnessctl

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
