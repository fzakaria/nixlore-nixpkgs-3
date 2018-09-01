From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sauce-connect: 4.4.12 -> 4.5.1
Date: Sat, 01 Sep 2018 13:27:37 +0000
Message-ID: <45856.c417859710@nixpkgs.nixlore.dev>
In-Reply-To: <45856@nixpkgs.nixlore.dev>
References: <45856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45856#issuecomment-417859710
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45856&attempt_id=f30e31cd-9178-429f-b64e-02d6aec80e00)

The following builds were skipped because they don't evaluate on x86_64-linux: sauce-connect

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
