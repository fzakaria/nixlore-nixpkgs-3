From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Enable desktop notifications for keybase-gui
Date: Sat, 24 Mar 2018 19:25:22 +0000
Message-ID: <37711.c375918339@nixpkgs.nixlore.dev>
In-Reply-To: <37711@nixpkgs.nixlore.dev>
References: <37711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37711#issuecomment-375918339
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37711&attempt_id=22ae8596-fdec-48b2-b2bd-2c2a3b44d80e)

The following builds were skipped because they don't evaluate on x86_64-darwin: keybase-gui

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
