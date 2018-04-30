From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmw: update hash missed in update to 0.43.0
Date: Mon, 30 Apr 2018 18:33:00 +0000
Message-ID: <39738.c385488270@nixpkgs.nixlore.dev>
In-Reply-To: <39738@nixpkgs.nixlore.dev>
References: <39738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39738#issuecomment-385488270
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39738&attempt_id=4b988355-0142-445a-a8d8-15810ea0e16d)

The following builds were skipped because they don't evaluate on x86_64-darwin: openmw

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
