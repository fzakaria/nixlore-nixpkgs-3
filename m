From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Remove gtk2 from gnome3 attrset
Date: Tue, 29 May 2018 13:30:23 +0000
Message-ID: <41209.c392777175@nixpkgs.nixlore.dev>
In-Reply-To: <41209@nixpkgs.nixlore.dev>
References: <41209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41209#issuecomment-392777175
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41209&attempt_id=cc798cdc-e1a5-438d-8b99-98c672925c3e)

The following builds were skipped because they don't evaluate on aarch64-linux: signal-desktop

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
