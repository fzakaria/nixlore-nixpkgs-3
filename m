From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maven: 3.5.3 -> 3.5.4
Date: Sat, 25 Aug 2018 00:14:11 +0000
Message-ID: <45615.c415913012@nixpkgs.nixlore.dev>
In-Reply-To: <45615@nixpkgs.nixlore.dev>
References: <45615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45615#issuecomment-415913012
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45615&attempt_id=af42f312-b259-4f74-90af-7fcdbdf10bd9)

The following builds were skipped because they don't evaluate on aarch64-linux: maven

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
