From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux_rpi, rasperrypifw, raspberrypi-tools: update to latest versions
Date: Sat, 13 Oct 2018 19:11:21 +0000
Message-ID: <48028.c429567607@nixpkgs.nixlore.dev>
In-Reply-To: <48028@nixpkgs.nixlore.dev>
References: <48028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48028#issuecomment-429567607
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48028&attempt_id=98c5f9bd-552b-4bb7-af39-ea2cd745da38)

The following builds were skipped because they don't evaluate on x86_64-darwin: raspberrypifw, raspberrypi-tools

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
