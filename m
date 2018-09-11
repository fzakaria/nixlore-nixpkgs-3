From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhcpcd: No need to hack around broken patchShebangs anymore
Date: Tue, 11 Sep 2018 21:15:40 +0000
Message-ID: <46542.c420428186@nixpkgs.nixlore.dev>
In-Reply-To: <46542@nixpkgs.nixlore.dev>
References: <46542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46542#issuecomment-420428186
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46542&attempt_id=a81affd0-c3d0-477b-b141-e6d88a4468fe)

The following builds were skipped because they don't evaluate on x86_64-darwin: dhcpcd

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
