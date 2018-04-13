From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emby: 3.3.0.0 -> 3.3.1.0
Date: Fri, 13 Apr 2018 12:55:40 +0000
Message-ID: <38900.c381126482@nixpkgs.nixlore.dev>
In-Reply-To: <38900@nixpkgs.nixlore.dev>
References: <38900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38900#issuecomment-381126482
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38900&attempt_id=55da1538-4ed6-4bf2-9948-b0f8fcc81297)

The following builds were skipped because they don't evaluate on aarch64-linux: emby

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
