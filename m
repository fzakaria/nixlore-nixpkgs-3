From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openbox: fix wrapping of openbox-xdg-autostart
Date: Thu, 24 May 2018 00:23:33 +0000
Message-ID: <41006.c391545061@nixpkgs.nixlore.dev>
In-Reply-To: <41006@nixpkgs.nixlore.dev>
References: <41006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41006#issuecomment-391545061
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41006&attempt_id=4e8aba14-5d8b-4daa-b933-6c037bd6952c)

The following builds were skipped because they don't evaluate on x86_64-darwin: openbox

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
