From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glusterfs: 3.12.4 -> 3.12.12
Date: Tue, 31 Jul 2018 23:06:16 +0000
Message-ID: <44279.c409396300@nixpkgs.nixlore.dev>
In-Reply-To: <44279@nixpkgs.nixlore.dev>
References: <44279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44279#issuecomment-409396300
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44279&attempt_id=addb7e1b-ef99-4c12-a236-a47c27518020)

The following builds were skipped because they don't evaluate on x86_64-darwin: glusterfs

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
