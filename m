From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jwm: 2.2.2 -> 1406
Date: Mon, 07 Mar 2016 18:49:32 +0000
Message-ID: <13739.c193390962@nixpkgs.nixlore.dev>
In-Reply-To: <13739@nixpkgs.nixlore.dev>
References: <13739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13739#issuecomment-193390962
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hrdinka, for a package I would use package `nixpkgs.config.packageOverrides` so that the system configuration could use my version of the nix expression for the package. Would that work for a module?
I have a clone of `nixpkgs` at `/alt/nixpkgs`. The new version for the window manager module is at`/alt/nixpkgs/nixos/modules/services/x11/window-managers/default.nix`. I do not think

```
nixpkgs.config.packageOverrides = pkgs: rec {
  window-managers = pkgs.callPackage /alt/nixpkgs/nixos/modules/services/x11/window-managers {};
}
```

would work.

So how can I rebuild my system to use my local version of the nix expression so that in the next boot `jwm` will be an option for the display manager?
