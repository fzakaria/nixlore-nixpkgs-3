From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.bcc: make it useable as a python library
Date: Tue, 29 May 2018 13:43:06 +0000
Message-ID: <40426.c392781244@nixpkgs.nixlore.dev>
In-Reply-To: <40426@nixpkgs.nixlore.dev>
References: <40426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40426#issuecomment-392781244
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40426&attempt_id=6e29aaaa-17df-49f8-ae8a-c0fc83627451)

The following builds were skipped because they don't evaluate on aarch64-linux: linuxPackages.bcc

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
