From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libinput: 0.12.0 -> 0.12.1
Date: Thu, 04 Oct 2018 19:44:38 +0000
Message-ID: <47870.c427145584@nixpkgs.nixlore.dev>
In-Reply-To: <47870@nixpkgs.nixlore.dev>
References: <47870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47870#issuecomment-427145584
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47870&attempt_id=73f5bd05-e226-4bfd-bee5-43e259864304)

The following builds were skipped because they don't evaluate on x86_64-darwin: gnome3.gnome-session

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
